// backend/src/middlewares/authMiddleware.js
import jwt from 'jsonwebtoken';

export const requireAuth = (req, res, next) => {
  const authHeader = req.headers.authorization;

  if (!authHeader || !authHeader.startsWith('Bearer ')) {
    return res.status(401).json({
      error: 'Authentification requise. Jeton de session manquant.'
    });
  }

  const token = authHeader.split(' ')[1];
  const secret = process.env.JWT_SECRET || 'soquibat_erp_bi_secret_key_2026';

  try {
    const decoded = jwt.verify(token, secret);
    // Attache l'identité certifiée par le serveur à l'objet requête
    req.user = decoded; // { id, login, nom, prenom, email, modules, hasAccessToVentes, isDevUser }
    next();
  } catch (err) {
    return res.status(401).json({
      error: 'Session expirée ou jeton invalide. Veuillez vous reconnecter.'
    });
  }
};