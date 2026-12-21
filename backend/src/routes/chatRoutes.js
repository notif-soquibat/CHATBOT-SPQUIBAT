// backend/src/routes/chatRoutes.js
import express from 'express';
import { handleChatMessage } from '../controllers/chatController.js';
import { requireAuth } from '../middlewares/authMiddleware.js';

const router = express.Router();

// La route /api/chat exige obligatoirement un JWT valide
router.post('/', requireAuth, handleChatMessage);

export default router;