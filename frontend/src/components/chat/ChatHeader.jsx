import React from 'react';
import { RotateCcw } from 'lucide-react';

export const ChatHeader = ({ onReset }) => {
  return (
    <header className="bg-white/95 backdrop-blur-md border-b border-slate-200/80 px-4 py-2.5 sm:px-6 shadow-xs flex items-center justify-between sticky top-0 z-30 shrink-0">
      {/* Logo SOQUIBAT */}
      <div className="flex items-center gap-3">
        <div className="flex flex-col select-none">
          <span className="text-xl sm:text-2xl font-black tracking-tight text-[#0A387E] leading-none">
            SOQUIBAT
          </span>
          <span className="text-[10px] sm:text-xs font-bold text-[#F36F21] tracking-widest pl-0.5 leading-none mt-0.5">
            GROUP
          </span>
        </div>

        <div className="h-6 w-px bg-slate-200 mx-1 hidden sm:block"></div>

      </div>

      {/* Statut + Bouton Reset */}
      <div className="flex items-center gap-2">
        <span className="inline-flex items-center gap-1.5 px-2.5 py-1 rounded-full bg-emerald-50 border border-emerald-200/60 text-emerald-700 text-xs font-semibold">
          <span className="w-2 h-2 rounded-full bg-emerald-500 animate-pulse"></span>
          <span className="text-[11px] tracking-wide">En direct</span>
        </span>

        {/* Bouton Reset */}
        <button
          onClick={onReset}
          className="p-1.5 text-slate-400 hover:text-[#0A387E] hover:bg-slate-100 rounded-lg transition-all active:scale-90"
          title="Nouvelle conversation"
        >
          <RotateCcw className="w-4 h-4" />
        </button>
      </div>
    </header>
  );
};