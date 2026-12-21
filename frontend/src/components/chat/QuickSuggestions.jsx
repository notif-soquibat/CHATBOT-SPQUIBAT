import React from 'react';

export const QuickSuggestions = ({ onSelect }) => {
  const suggestions = [
    "CA 2025 pour le site TAR (TUNISCO)",
    "CA 2025 Côte d'Ivoire (Zone 4, Bassam...)",
    "CA 2025 Sousse (SSS)",
    "CA global Sfax 2025",
    "Top clients"
  ];

  return (
    <div className="flex gap-2 overflow-x-auto pb-2 scrollbar-none">
      {suggestions.map((text, idx) => (
        <button
          key={idx}
          onClick={() => onSelect(text)}
          className="whitespace-nowrap bg-white hover:bg-slate-50 text-slate-700 text-xs font-medium px-3 py-1.5 rounded-full border border-slate-300 shadow-xs transition-all hover:border-[#0A387E] shrink-0 active:scale-95"
        >
          {text}
        </button>
      ))}
    </div>
  );
};