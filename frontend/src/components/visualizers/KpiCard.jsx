import React from 'react';
import { TrendingUp, MapPin, Calendar } from 'lucide-react';

export const KpiCard = ({ data }) => {
  return (
    <div className="mt-3 bg-gradient-to-br from-white to-slate-50 border border-slate-200 rounded-xl p-4 shadow-sm">
      <div className="flex items-center justify-between mb-2">
        <span className="text-xs font-semibold uppercase tracking-wider text-slate-500">
          Chiffre d'Affaires Réalisé
        </span>
        <TrendingUp className="w-4 h-4 text-soquibat-orange" />
      </div>

      <div className="text-2xl sm:text-3xl font-extrabold text-soquibat-blue mb-3">
        {data.montant}
      </div>

      <div className="flex flex-wrap gap-2 pt-2 border-t border-slate-100 text-xs">
        <span className="inline-flex items-center gap-1 bg-slate-100 text-slate-700 px-2.5 py-1 rounded-md font-medium">
          <MapPin className="w-3 h-3 text-soquibat-orange" /> Site : {data.site}
        </span>
        <span className="inline-flex items-center gap-1 bg-slate-100 text-slate-700 px-2.5 py-1 rounded-md font-medium">
          <Calendar className="w-3 h-3 text-soquibat-blue" /> Exercice : {data.annee}
        </span>
        {data.statut && (
          <span className="text-slate-400 italic self-center ml-auto">
            {data.statut}
          </span>
        )}
      </div>
    </div>
  );
};