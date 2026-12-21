// backend/src/controllers/chatController.js
import crypto from 'crypto';
import * as llmService from '../services/llmService.js';
import * as dbService from '../services/dbService.js';
import * as promptService from '../services/promptService.js';
import { runPythonCalculator } from '../services/pythonService.js';
import { LLM_CONFIG } from '../services/constants.js';

const sessions = new Map();
const inFlight = new Set();

const cleanAggregates = (aggregates = {}) => {
  const out = {};
  for (const [col, stats] of Object.entries(aggregates)) {
    if (/MOYEN|TAUX|PCT|RATIO|PRIX/i.test(col)) {
      const { sum, ...rest } = stats || {};
      out[col] = rest;
    } else {
      out[col] = stats;
    }
  }
  return out;
};

const generateSQL = async (question) => {
  const ask = async (extra = '') => {
    const prompt = promptService.buildSQLGenerationPrompt(question) + extra;
    const raw = await llmService.chat({
      messages: [{ role: 'user', content: prompt }],
      temperature: LLM_CONFIG.TEMPERATURE_SQL,
      maxTokens: 400
    });
    return promptService.extractSQL(raw);
  };

  let sql = await ask();

  if (/PANIER_MOYEN/i.test(sql) && !/panier/i.test(question)) {
    console.warn('⚠️ [SQL] Exemple de panier moyen recopié hors sujet, relance...');
    sql = await ask(
      '\nATTENTION : réponds STRICTEMENT à la question posée sans injecter de calcul de panier moyen non demandé.\n'
    );
  }
  return sql;
};

export const handleChatMessage = async (req, res) => {
  const startTime = Date.now();
  const { question } = req.body;

  // ─── P3 : CONTRÔLE D'ACCÈS ET IDENTITÉ SERVEUR STRICTE ────────
  const user = req.user; // Garanti par requireAuth, jamais lu depuis req.body
  const userLogin = user.login;

  // Vérification bloquante du droit au module Ventes
  if (!user.hasAccessToVentes) {
    console.warn(`⛔ [Accès Refusé] L'utilisateur ${userLogin} n'a pas accès au module Ventes.`);
    return res.status(403).json({
      reponse: 'Vous n\'avez pas les autorisations nécessaires pour accéder à ce module. Veuillez contacter votre administrateur.',
      error: 'ModuleAccessDenied',
      duree: Date.now() - startTime
    });
  }

  if (!question || typeof question !== 'string') {
    return res.status(400).json({ error: 'Le champ "question" est requis.' });
  }

  // Clé de session isolée par utilisateur : impossible pour l'utilisateur B d'interférer avec A
  const clientSessionId = req.body.sessionId || `sess-${crypto.randomUUID()}`;
  const sessionKey = `${userLogin}:${clientSessionId}`;

  if (inFlight.has(sessionKey)) {
    return res.status(429).json({
      error: 'Une requête est déjà en cours de traitement pour votre session.',
      duree: Date.now() - startTime
    });
  }
  inFlight.add(sessionKey);

  const history = sessions.get(sessionKey) || [];

  try {
    console.log(`\n💬 [Chat] Utilisateur vérifié : ${userLogin} | Question : "${question}"`);

    // 1. Génération SQL
    let sqlQuery = await generateSQL(question);
    sqlQuery = promptService.ensureTopLimit(sqlQuery);
    console.log(`📝 [SQL Généré] :\n${sqlQuery}`);

    // 2. Validation de sécurité (Node.js en attendant le Service 2 Python)
    const validation = promptService.validateSQL(sqlQuery);
    if (!validation.valid) {
      return res.status(400).json({
        reponse: `Requête bloquée par sécurité (${validation.reason}).`,
        sql: sqlQuery,
        donnees: [],
        duree: Date.now() - startTime
      });
    }

    // 3. Exécution SQL Server
    const queryResult = await dbService.executeQuery(sqlQuery);
    console.log(`✅ [SQL Server] ${queryResult.rowsCount} ligne(s) en ${queryResult.durationMs}ms`);

    // 4. Calculs statistiques déterministes (Sandbox)
    const pythonAnalysis = await runPythonCalculator(queryResult.recordset);
    pythonAnalysis.aggregates = cleanAggregates(pythonAnalysis.aggregates);

    // 5. Synthèse LLM (avec chiffres certifiés injectés)
    const answerPrompt = promptService.buildAnswerPrompt(
      question, sqlQuery, queryResult.recordset, pythonAnalysis
    );
    const finalAnswer = await llmService.chat({
      messages: [{ role: 'user', content: answerPrompt }],
      temperature: LLM_CONFIG.TEMPERATURE_ANSWER,
      maxTokens: 500
    });

    // Maintien d'un historique limité à 6 messages par utilisateur/session
    history.push({ role: 'user', content: question });
    history.push({ role: 'assistant', content: finalAnswer, sql: sqlQuery });
    if (history.length > 6) history.splice(0, history.length - 6);
    sessions.set(sessionKey, history);

    return res.json({
      reponse: finalAnswer,
      sql: sqlQuery,
      donnees: queryResult.recordset,
      metrics: pythonAnalysis.aggregates,
      visual: {
        type: pythonAnalysis.visual.type,
        recommended_chart: pythonAnalysis.visual.recommended_chart,
        columns: queryResult.recordset.length > 0 ? Object.keys(queryResult.recordset[0]) : [],
        rowCount: queryResult.rowsCount
      },
      sessionId: clientSessionId,
      duree: Date.now() - startTime
    });

  } catch (error) {
    console.error('❌ [Erreur Chatbot] :', error.message);
    return res.status(500).json({
      error: error.message || 'Une erreur interne est survenue.',
      duree: Date.now() - startTime
    });
  } finally {
    inFlight.delete(sessionKey);
  }
};