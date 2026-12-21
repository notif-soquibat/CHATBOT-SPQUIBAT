// backend/src/services/sqliteService.js
import sqlite3 from 'sqlite3';
import path from 'path';
import fs from 'fs';
import { fileURLToPath } from 'url';

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const DB_PATH = path.resolve(__dirname, '../../', process.env.SQLITE_DB_PATH || 'chatDB.db');

const openDb = () => {
  if (!fs.existsSync(DB_PATH)) {
    throw new Error(`Base SQLite introuvable à : ${DB_PATH}`);
  }
  return new sqlite3.Database(DB_PATH, sqlite3.OPEN_READWRITE);
};

export const syncConnectedUser = async (adUser) => {
  const db = openDb();

  return new Promise((resolve, reject) => {
    db.serialize(() => {
      db.all('PRAGMA table_info("Utilisateurs")', (err, cols) => {
        if (err) {
          db.close();
          return reject(err);
        }

        const nomColInfo = (cols || []).find(c => c.name.trim().toLowerCase() === 'nom');
        const nomCol = nomColInfo ? `"${nomColInfo.name}"` : '"Nom"';

        const login = (adUser.username || '').trim();
        const nom = (adUser.displayName || '').split(' ')[1] || adUser.username;
        const prenom = (adUser.displayName || '').split(' ')[0] || '';
        const etat = 'Actif';

        db.get(
          'SELECT "ID", "Login" FROM "Utilisateurs" WHERE "Login" = ? COLLATE NOCASE',
          [login],
          (errFind, existing) => {
            if (errFind) {
              db.close();
              return reject(errFind);
            }

            if (existing) {
              db.run(
                `UPDATE "Utilisateurs" SET ${nomCol} = ?, "Prenom" = ?, "Etat" = ? WHERE "ID" = ?`,
                [nom, prenom, etat, existing.ID],
                (updateErr) => {
                  if (updateErr) {
                    db.close();
                    return reject(updateErr);
                  }
                  fetchUserPermissions(db, existing.ID, login, nom, prenom, adUser.isDevUser, resolve, reject);
                }
              );
            } else {
              db.get('SELECT COALESCE(MAX("ID"), 0) + 1 AS nextId FROM "Utilisateurs"', (idErr, row) => {
                if (idErr) {
                  db.close();
                  return reject(idErr);
                }
                const newId = row ? row.nextId : 1;

                db.run(
                  `INSERT INTO "Utilisateurs" ("ID", "Login", ${nomCol}, "Prenom", "Etat") VALUES (?, ?, ?, ?, ?)`,
                  [newId, login, nom, prenom, etat],
                  (insertErr) => {
                    if (insertErr) {
                      db.close();
                      return reject(insertErr);
                    }
                    fetchUserPermissions(db, newId, login, nom, prenom, adUser.isDevUser, resolve, reject);
                  }
                );
              });
            }
          }
        );
      });
    });
  });
};

function fetchUserPermissions(db, userId, login, nom, prenom, isDevUser, resolve, reject) {
  const query = `
    SELECT DISTINCT M."NOM_MODULE", F."Fonction"
    FROM "Utilisateurs_Fonctionnalites" UF
    JOIN "Fonctionnalites" F ON UF."FonctionID" = F."ID"
    JOIN "Modules" M ON F."ModuleID" = M."ID"
    WHERE UF."UtilisateurID" = ?
  `;

  db.all(query, [userId], (err, rows) => {
    db.close();
    if (err) return reject(err);

    const modules = [...new Set((rows || []).map(r => r.NOM_MODULE))];
    const fonctions = (rows || []).map(r => r.Fonction);

    // En mode DEV explicite (admin de test), accès accordé par commodité
    // Pour tout utilisateur réel, l'accès dépend STRICTEMENT des tables de droits
    const hasAccessToVentes = isDevUser === true
      ? true
      : modules.some(m => m.toUpperCase().includes('VENTE'));

    resolve({
      id: userId,
      login,
      nom,
      prenom,
      modules,
      fonctions,
      hasAccessToVentes
    });
  });
}