import React from 'react';
import { Award } from 'lucide-react';

export const TopClientsTable = ({ data }) => {
  return (
    <div className="mt-3 bg-white border border-slate-200 rounded-xl overflow-hidden shadow-sm">
      <div className="bg-slate-50 px-4 py-2 border-b border-slate-200 flex items-center gap-2">
        <Award className="w-4 h-4 text-soquibat-orange" />
        <h4 className="text-xs font-bold text-slate-700 uppercase tracking-wide">
          {data.title || "Classement Clients"}
        </h4>
      </div>

      <div className="overflow-x-auto">
        <table className="w-full text-left text-xs sm:text-sm">
          <thead className="bg-slate-50/50 text-slate-500 text-xs border-b border-slate-100">
            <tr>
              <th className="py-2 px-3">Client</th>
              <th className="py-2 px-3 text-right">CA Réalisé</th>
              <th className="py-2 px-3 text-right">Part</th>
            </tr>
          </thead>
          <tbody className="divide-y divide-slate-100">
            {data.items.map((client, index) => (
              <tr key={index} className="hover:bg-slate-50/80 transition-colors">
                <td className="py-2.5 px-3">
                  <div className="font-semibold text-slate-800">{client.nom}</div>
                  <div className="text-[11px] text-slate-400 font-mono">{client.code}</div>
                </td>
                <td className="py-2.5 px-3 text-right font-bold text-soquibat-blue">
                  {client.ca}
                </td>
                <td className="py-2.5 px-3 text-right">
                  <span className="inline-block bg-orange-50 text-soquibat-orange font-semibold text-xs px-2 py-0.5 rounded">
                    {client.part}
                  </span>
                </td>
              </tr>
            ))}
          </tbody>
        </table>
      </div>
    </div>
  );
};