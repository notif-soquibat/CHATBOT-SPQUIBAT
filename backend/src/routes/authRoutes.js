// backend/src/routes/authRoutes.js
import express from 'express';
import * as authController from '../controllers/authController.js';
import { spawn } from 'child_process';
import path from 'path';

const router = express.Router();

router.post('/login', authController.login);

// Déclencheur API de synchronisation AD -> SQLite
router.post('/sync-users', (req, res) => {
  const scriptPath = path.resolve('scripts', 'syncUsers.js');
  const node = spawn('node', [scriptPath]);

  let stdout = '';
  let stderr = '';

  node.stdout.on('data', d => { stdout += d.toString(); });
  node.stderr.on('data', d => { stderr += d.toString(); });

  node.on('close', code => {
    if (code !== 0) {
      return res.status(500).json({ error: 'Échec synchronisation', details: stderr });
    }
    res.json({ message: 'Synchronisation AD -> SQLite réussie', details: stdout.trim() });
  });
});

export default router;