import { simulateSageX3Response } from './mockSageData';

const USE_MOCK = true; // ⚠️ Passer à "false" quand .NET 9 sera connecté
const API_URL = "http://localhost:5000/api/chat";

export const sendChatMessage = async (question, conversationHistory) => {
  if (USE_MOCK) {
    // On passe aussi conversationHistory pour simuler la mémoire contextuelle !
    return await simulateSageX3Response(question, conversationHistory);
  }

  const response = await fetch(API_URL, {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ question, history: conversationHistory })
  });

  if (!response.ok) {
    throw new Error("Erreur de connexion au serveur.");
  }

  return await response.json();
};