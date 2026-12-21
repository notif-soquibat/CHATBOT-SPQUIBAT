import React, { useRef, useEffect } from 'react';
import { ChatHeader } from './components/chat/ChatHeader';
import { MessageItem } from './components/chat/MessageItem';
import { TypingIndicator } from './components/chat/TypingIndicator';
import { QuickSuggestions } from './components/chat/QuickSuggestions';
import { ChatInput } from './components/chat/ChatInput';
import { useChat } from './hooks/useChat';

export default function App() {
  const { messages, isLoading, sendMessage, resetChat } = useChat();
  const messagesEndRef = useRef(null);

  useEffect(() => {
    messagesEndRef.current?.scrollIntoView({ behavior: 'smooth' });
  }, [messages, isLoading]);

  return (
    <div className="fixed inset-0 h-[100dvh] w-full flex flex-col bg-slate-100 overflow-hidden">
      {/* 1. Header avec bouton Reset */}
      <ChatHeader onReset={resetChat} />

      {/* 2. Zone de messages */}
      <main className="flex-1 overflow-y-auto p-4 sm:p-6 space-y-4 max-w-4xl w-full mx-auto">
        {messages.map((msg) => (
          <MessageItem key={msg.id} message={msg} />
        ))}
        {isLoading && <TypingIndicator />}
        <div ref={messagesEndRef} />
      </main>

      {/* 3. Pied de page & Saisie ancrés en bas */}
      <footer className="bg-white/80 backdrop-blur-md border-t border-slate-200 p-3 sm:p-4 shrink-0">
        <div className="max-w-4xl mx-auto space-y-2">
          <QuickSuggestions onSelect={sendMessage} />
          <ChatInput onSend={sendMessage} disabled={isLoading} />
        </div>
      </footer>
    </div>
  );
}