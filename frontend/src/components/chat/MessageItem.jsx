import React from 'react';
import { KpiCard } from '../visualizers/KpiCard';
import { TopClientsTable } from '../visualizers/TopClientsTable';

export const MessageItem = ({ message }) => {
  const isUser = message.sender === 'user';

  return (
    <div className={`flex gap-2.5 sm:gap-3 ${isUser ? 'justify-end' : 'justify-start'} animate-fadeIn`}>
      {!isUser && (
        <div className="w-7 h-7 sm:w-8 sm:h-8 rounded-full bg-[#0A387E] text-white flex items-center justify-center font-bold text-xs shrink-0 mt-1 shadow-xs">
          S
        </div>
      )}

      <div className={`max-w-[88%] sm:max-w-[78%] rounded-2xl p-3.5 sm:p-4 shadow-xs text-sm sm:text-base leading-relaxed ${
        isUser 
          ? 'bg-[#0A387E] text-white rounded-tr-xs font-medium' 
          : 'bg-white text-slate-800 border border-slate-200/80 rounded-tl-xs'
      }`}>
        <p className="whitespace-pre-line">
          {message.text}
        </p>

        {!isUser && message.data?.type === 'kpi' && (
          <KpiCard data={message.data} />
        )}

        {!isUser && message.data?.type === 'table' && (
          <TopClientsTable data={message.data} />
        )}

        <div className={`text-[10px] mt-2 flex justify-end font-normal ${isUser ? 'text-blue-200' : 'text-slate-400'}`}>
          {message.timestamp}
        </div>
      </div>
    </div>
  );
};