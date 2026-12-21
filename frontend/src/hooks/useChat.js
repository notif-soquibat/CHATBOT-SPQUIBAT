import { useState } from 'react';
import { sendChatMessage } from '../services/chatService';

export const useChat = () => {
  const [messages, setMessages] = useState([
    {
      id: 1,
      sender: 'bot',
      text: "Bonjour. Quelle analyse commerciale ou chiffre d'affaires souhaitez-vous consulter ?",
      timestamp: new Date().toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' })
    }
  ]);
  const [isLoading, setIsLoading] = useState(false);

  const sendMessage = async (userText) => {
    if (!userText.trim() || isLoading) return;

    const userMessage = {
      id: Date.now(),
      sender: 'user',
      text: userText,
      timestamp: new Date().toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' })
    };

    setMessages(prev => [...prev, userMessage]);
    setIsLoading(true);

    try {
      const response = await sendChatMessage(userText, messages);
      const botMessage = {
        id: Date.now() + 1,
        sender: 'bot',
        text: response.text,
        data: response.data,
        timestamp: new Date().toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' })
      };
      setMessages(prev => [...prev, botMessage]);
    } catch (err) {
      setMessages(prev => [
        ...prev,
        {
          id: Date.now() + 1,
          sender: 'bot',
          text: "Information indisponible pour le moment. Veuillez réessayer.",
          timestamp: new Date().toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' })
        }
      ]);
    } finally {
      setIsLoading(false);
    }
  };

  const resetChat = () => {
    setMessages([
      {
        id: 1,
        sender: 'bot',
        text: "Bonjour. Quelle analyse commerciale ou chiffre d'affaires souhaitez-vous consulter ?",
        timestamp: new Date().toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' })
      }
    ]);
  };

  return { messages, isLoading, sendMessage, resetChat };
};