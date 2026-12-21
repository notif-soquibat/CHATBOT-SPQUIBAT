// backend/src/controllers/authController.js
import jwt from 'jsonwebtoken';
import * as ldapService from '../services/ldapService.js';
import { syncConnectedUser } from '../services/sqliteService.js';

export const login = async (req, res) => {
  const { username, password } = req.body;

  if (!username || !password) {
    return res.status(400).json({ message: 'Identifiant et mot de passe requis' });
  }

  try {
    // 1. Authentification Active Directory (ou Dev bypass)
    const adUser = await ldapService.authenticate(username, password);

    // 2. Synchronisation et lecture stricte des permissions SQLite de cet utilisateur
    const userProfile = await syncConnectedUser(adUser);

    console.log(`👤 [Session Active] ${userProfile.login} connecté (Accès Ventes: ${userProfile.hasAccessToVentes})`);

    // 3. Signature du jeton JWT avec les droits certifiés par le backend
    const secret = process.env.JWT_SECRET || 'soquibat_erp_bi_secret_key_2026';
    const token = jwt.sign(
      {
        id: userProfile.id,
        login: userProfile.login,
        nom: userProfile.nom,
        prenom: userProfile.prenom,
        email: adUser.email,
        modules: userProfile.modules,
        hasAccessToVentes: userProfile.hasAccessToVentes,
        isDevUser: adUser.isDevUser === true
      },
      secret,
      { expiresIn: '8h' }
    );

    return res.status(200).json({
      message: 'Login successful',
      token,
      user: {
        id: userProfile.id,
        login: userProfile.login,
        nom: userProfile.nom,
        prenom: userProfile.prenom,
        email: adUser.email,
        modules: userProfile.modules,
        hasAccessToVentes: userProfile.hasAccessToVentes
      },
      isDevMode: process.env.NODE_ENV === 'development'
    });
  } catch (error) {
    console.error('❌ [Auth Error] :', error.message);
    return res.status(401).json({ message: error.message || "Échec de l'authentification" });
  }
};