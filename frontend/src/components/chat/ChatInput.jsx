import React, { useState } from 'react';
import { SendHorizonal } from 'lucide-react';

export const ChatInput = ({ onSend, disabled }) => {
  const [input, setInput] = useState('');

  const handleSubmit = (e) => {
    e.preventDefault();
    if (input.trim() && !disabled) {
      onSend(input);
      setInput('');
    }
  };

  return (
    <form onSubmit={handleSubmit} className="flex items-center gap-2">
      <input
        type="text"
        value={input}
        onChange={(e) => setInput(e.target.value)}
        disabled={disabled}
        placeholder="Posez votre question sur les ventes (ex: CA site TAR 2025...)"
        className="flex-1 bg-white border border-slate-300 focus:border-soquibat-blue focus:ring-2 focus:ring-blue-100 rounded-xl px-4 py-3 text-sm text-slate-800 placeholder-slate-400 outline-none transition-all disabled:bg-slate-100"
      />
      <button
        type="submit"
        disabled={disabled || !input.trim()}
        className="bg-soquibat-orange hover:bg-soquibat-orangeHover text-white p-3 rounded-xl transition-all shadow-sm disabled:opacity-40 disabled:cursor-not-allowed active:scale-95 shrink-0"
      >
        <SendHorizonal className="w-5 h-5" />
      </button>
    </form>
  );
};