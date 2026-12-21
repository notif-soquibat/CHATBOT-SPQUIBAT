// backend/src/server.js
import 'dotenv/config';
import express from 'express';
import cors from 'cors';
import authRoutes from './routes/authRoutes.js';
import chatRoutes from './routes/chatRoutes.js';
import * as dbService from './services/dbService.js';
import { SERVER_CONFIG } from './services/constants.js';

const app = express();
const PORT = SERVER_CONFIG.PORT;

app.use(cors({ origin: process.env.CORS_ORIGIN || '*' }));
app.use(express.json({ limit: SERVER_CONFIG.BODY_LIMIT }));
app.use(express.urlencoded({ limit: SERVER_CONFIG.BODY_LIMIT, extended: true }));

app.use((req, res, next) => {
  console.log(`[${new Date().toISOString()}] ${req.method} ${req.url}`);
  next();
});

app.get('/api/health', async (req, res) => {
  try {
    const isDbConnected = await dbService.testConnection();
    res.json({
      status: 'UP',
      database: isDbConnected ? 'CONNECTED' : 'DISCONNECTED',
      timestamp: new Date().toISOString()
    });
  } catch (err) {
    res.status(500).json({ status: 'DOWN', error: err.message });
  }
});

app.use('/api/auth', authRoutes);
app.use('/api/chat', chatRoutes);

app.listen(PORT, async () => {
  console.log(`\n=================================================`);
  console.log(`🚀 Serveur SOQUIBAT Chatbot actif sur le port ${PORT}`);
  console.log(`📦 Schéma Sage X3 ciblé : SOQPROD`);
  console.log(`🤖 Modèle LLM : ${process.env.OLLAMA_MODEL || 'llama3.2'}`);
  console.log(`🔑 Authentification Active Directory + JWT activée`);
  console.log(`=================================================\n`);

  try {
    await dbService.testConnection();
    console.log('✅ Connexion SQL Server (Sage X3) établie avec succès.');
  } catch (e) {
    console.error('⚠️ Attention : SQL Server non joignable au démarrage :', e.message);
  }
});