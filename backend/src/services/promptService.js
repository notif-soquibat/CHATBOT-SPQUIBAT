import {
  REGEX, SQL_CONFIG, DB_CONFIG, DB_SCHEMA, DB_RELATIONS, DB_SAMPLES
} from './constants.js';

const SCHEMA = DB_CONFIG.SCHEMA || 'SOQPROD';
const TABLES = DB_SCHEMA.tables || {};
const ALLOWED_TABLES = new Set(Object.keys(TABLES).map((t) => t.toUpperCase()));

const TABLE_KEYWORDS = {
  SINVOICE:   ['ca', 'chiffre', 'factur', 'avoir', 'vente', 'panier', 'site', 'ttc', 'ht'],
  SINVOICED:  ['marge', 'article', 'famille', 'quantité', 'quantite', 'prix de revient', 'ligne'],
  SORDER:     ['commande', 'carnet', 'soldée', 'soldee'],
  SORDERQ:    ['reste à livrer', 'reste a livrer', 'quantité commandée', 'ligne de commande'],
  SDELIVERY:  ['livraison', 'livré', 'livre', 'bl', 'retour'],
  BPCUSTOMER: ['client', 'catégorie client', 'bloqué', 'bloque', 'actif'],
  ITMMASTER:  ['article', 'produit', 'rupture', 'référence', 'reference'],
  SALESREP:   ['commercial', 'représentant', 'representant']
};

const pickTables = (question, max = 3) => {
  const q = ` ${question.toLowerCase().replace(/[?!.,;:()'"]/g, ' ')} `;
  const scored = Object.entries(TABLE_KEYWORDS)
    .filter(([t]) => ALLOWED_TABLES.has(t))
    .map(([t, kws]) => [t, kws.filter((k) => q.includes(` ${k} `)).length])
    .filter(([, s]) => s > 0)
    .sort((a, b) => b[1] - a[1])
    .slice(0, max)
    .map(([t]) => t);
  if (scored.length) return scored;
  return ALLOWED_TABLES.has('SINVOICE') ? ['SINVOICE'] : [...ALLOWED_TABLES].slice(0, 1);
};

const describeTable = (name) => {
  const cols = (TABLES[name]?.columns || [])
    .map((c) => `  - ${c.name} (${c.type}) : ${c.description}`)
    .join('\n');
  return `TABLE ${SCHEMA}.${name}\n${cols}`;
};

const describeJoins = (tables) => {
  const set = new Set(tables);
  return (DB_RELATIONS.joinClauses || [])
    .filter((j) => set.has(j.from) && set.has(j.to))
    .map((j) => `  - ${j.description} : ${j.sql}`)
    .join('\n');
};

const describeValues = (tables) => {
  const lines = [];
  for (const t of DB_SAMPLES.tables || []) {
    if (!tables.includes(t.name)) continue;
    for (const [col, vals] of Object.entries(t.statuses || {})) lines.push(`  - ${t.name}.${col} : ${vals}`);
  }
  return lines.join('\n');
};

export const buildSQLGenerationPrompt = (userQuestion) => {
  const tables = pickTables(userQuestion);
  const joins = describeJoins(tables);
  const values = describeValues(tables);

  return `Tu es un expert SQL Server Sage X3. Génère UNE SEULE requête SELECT qui répond EXACTEMENT à la QUESTION.
Utilise uniquement les tables et colonnes listées ci-dessous, préfixées par ${SCHEMA}.

### TABLES ET COLONNES
${tables.map(describeTable).join('\n\n')}
${joins ? `\n### JOINTURES AUTORISÉES\n${joins}\n` : ''}
${values ? `\n### VALEURS CONNUES\n${values}\n` : ''}
### RÈGLES
- Chiffre d'affaires net = SUM(SNS_0 * AMTNOTL_0) sur ${SCHEMA}.SINVOICE avec STA_0 = 3 (montants en TND).
- Site facture = FCY_0 (SINVOICE) ; Site commande = SALFCY_0 (SORDER).
- Préfixe chaque colonne par l'alias de table correspondant.
- Pas de requêtes d'action (INSERT/UPDATE/DELETE).

### QUESTION
"${userQuestion}"

Réponds uniquement avec le code SQL dans un bloc \`\`\`sql ... \`\`\` :`;
};

const qualifyTables = (sqlQuery) =>
  sqlQuery.replace(/\b(FROM|JOIN)(\s+)(\w+)\b(?!\s*\.)/gi, (m, kw, sp, name) =>
    ALLOWED_TABLES.has(name.toUpperCase()) ? `${kw}${sp}${SCHEMA}.${name}` : m
  );

const validateTables = (sqlQuery) => {
  // Supporte : TABLE, SCHEMA.TABLE ou DATABASE.SCHEMA.TABLE
  const refs = [...sqlQuery.matchAll(/\b(?:FROM|JOIN)\s+(?:\[?\w+\]?\.)*(?:\[?(\w+)\]?)/gi)]
    .map((m) => m[1].toUpperCase())
    .filter((t) => t !== SCHEMA.toUpperCase() && t !== DB_CONFIG.DATABASE.toUpperCase());

  const unknown = refs.filter((t) => !ALLOWED_TABLES.has(t));
  return unknown.length
    ? { valid: false, reason: `Table non autorisée : ${[...new Set(unknown)].join(', ')}` }
    : { valid: true };
};

export const validateSQL = (sqlQuery) => {
  if (!sqlQuery || typeof sqlQuery !== 'string') return { valid: false, reason: 'Requête vide' };
  const clean = sqlQuery.trim().toUpperCase();

  if (!clean.startsWith('SELECT')) return { valid: false, reason: 'Seul SELECT est autorisé.' };
  if (clean.includes(';')) return { valid: false, reason: 'Requêtes multiples interdites.' };

  for (const kw of SQL_CONFIG.BLOCKED_KEYWORDS) {
    if (new RegExp(`\\b${kw}\\b`, 'i').test(clean)) {
      return { valid: false, reason: `Mot-clé interdit : ${kw}` };
    }
  }

  for (const prefix of SQL_CONFIG.BLOCKED_PREFIXES || ['XP_', 'SP_']) {
    if (new RegExp(`\\b${prefix}`, 'i').test(clean)) {
      return { valid: false, reason: `Procédure interdite : ${prefix}*` };
    }
  }

  return validateTables(sqlQuery);
};

export const extractSQL = (rawLLMResponse) => {
  if (!rawLLMResponse) return '';
  const cleaned = rawLLMResponse.replace(REGEX.THINK_TAGS, '');
  const match = cleaned.match(REGEX.SQL_BLOCK);
  let sql = match && match[1] ? match[1] : cleaned;

  const idx = sql.search(/\bSELECT\b/i);
  if (idx === -1) return '';
  sql = sql.slice(idx).replace(/;+\s*$/, '').trim();

  return qualifyTables(sql);
};

export const ensureTopLimit = (sqlQuery, limit = DB_CONFIG.DEFAULT_TOP_ROWS) => {
  const trimmed = sqlQuery.trim();
  if (/^SELECT\s+(DISTINCT\s+)?TOP\s+\d+/i.test(trimmed)) return trimmed;
  if (!/\bGROUP\s+BY\b/i.test(trimmed) && /^SELECT\s+(SUM|COUNT|AVG|MIN|MAX)\s*\(/i.test(trimmed)) {
    return trimmed;
  }
  if (/^SELECT\s+DISTINCT\s+/i.test(trimmed)) {
    return trimmed.replace(/^SELECT\s+DISTINCT\s+/i, `SELECT DISTINCT TOP ${limit} `);
  }
  return trimmed.replace(/^SELECT\s+/i, `SELECT TOP ${limit} `);
};

export const buildAnswerPrompt = (userQuestion, sqlQuery, rawData, pythonAnalysis) => {
  const rows = rawData || [];
  return `Tu es le Directeur du Contrôle de Gestion de SOQUIBAT Group. Rédige une synthèse courte et professionnelle.

QUESTION : "${userQuestion}"
CHIFFRES CERTIFIÉS : ${JSON.stringify(pythonAnalysis.aggregates)}
DONNÉES (${rows.length} lignes) : ${JSON.stringify(rows.slice(0, 10))}

CONSIGNES :
1. Aucun calcul manuel, utilise uniquement les chiffres certifiés.
2. Formate les montants en TND (ex: 1 250,500 TND).
3. 150 mots maximum.`;
};