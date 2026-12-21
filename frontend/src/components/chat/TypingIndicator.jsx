import React from 'react';

export const TypingIndicator = () => {
  return (
    <div className="flex gap-2.5 items-center">
      <div className="w-7 h-7 rounded-full bg-[#0A387E] text-white flex items-center justify-center font-bold text-xs shrink-0">
        S
      </div>
      <div className="bg-white border border-slate-200/80 px-4 py-2.5 rounded-2xl rounded-tl-xs shadow-xs flex items-center gap-1.5">
        <span className="w-1.5 h-1.5 rounded-full bg-[#F36F21] animate-bounce"></span>
        <span className="w-1.5 h-1.5 rounded-full bg-[#0A387E] animate-bounce [animation-delay:0.2s]"></span>
        <span className="w-1.5 h-1.5 rounded-full bg-slate-400 animate-bounce [animation-delay:0.4s]"></span>
        <span className="text-xs text-slate-500 ml-2 font-medium">Recherche en cours...</span>
      </div>
    </div>
  );
};