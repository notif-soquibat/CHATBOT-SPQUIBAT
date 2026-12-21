// Définition des devises par société juridique
const DEVISES_SOCIETES = {
  SCI: { devise: "FCFA", decimales: 0, pays: "Côte d'Ivoire" },
  SOQ: { devise: "DT", decimales: 3, pays: "Tunisie" },
  TUN: { devise: "DT", decimales: 3, pays: "Tunisie" },
  SUP: { devise: "DT", decimales: 3, pays: "Tunisie" },
  MSC: { devise: "DT", decimales: 3, pays: "Tunisie" },
  STF: { devise: "DT", decimales: 3, pays: "Tunisie" },
  EUP: { devise: "DT", decimales: 3, pays: "Tunisie" },
  MSY: { devise: "DT", decimales: 3, pays: "Tunisie" },
  PAD: { devise: "DT", decimales: 3, pays: "Tunisie" },
  SJT: { devise: "DT", decimales: 3, pays: "Tunisie" },
  TIM: { devise: "DT", decimales: 3, pays: "Tunisie" }
};

// Référentiel complet avec la bonne devise et des montants cohérents (FCFA en millions)
const SITES_SAGE = [
  { code: "BUV", nom: "BUVETTE Djebel Ouest", societe: "MSC", keywords: ["buv", "buvette"], baseCA: 145000 },
  { code: "EUH", nom: "LA SOCIETE EUPHRON", societe: "EUP", keywords: ["euh", "euphron"], baseCA: 620000 },
  { code: "MDJ", nom: "MSC Djebel Ouest", societe: "MSC", keywords: ["mdj", "msc djebel"], baseCA: 1850000 },
  { code: "MFX", nom: "MSC SFAX", societe: "MSC", keywords: ["mfx", "msc sfax"], baseCA: 1420000 },
  { code: "MSA", nom: "THE M STAY", societe: "MSY", keywords: ["msa", "m stay", "stay"], baseCA: 380000 },
  { code: "PAS", nom: "SUNSET LOISIR PADEL CONNECTION", societe: "PAD", keywords: ["pas", "padel", "sunset"], baseCA: 290000 },
  { code: "SAR", nom: "SOQUIBAT Ariana", societe: "SOQ", keywords: ["sar", "ariana"], baseCA: 2450000 },
  // 🇨🇮 Côte d'Ivoire (SCI) - Montants en FCFA
  { code: "SBA", nom: "Soquibat CI Bassam", societe: "SCI", keywords: ["sba", "ci bassam", "bassam"], baseCA: 650000000 },
  { code: "SBO", nom: "SOQUIBAT BOUJARDGA", societe: "SOQ", keywords: ["sbo", "soquibat boujardga", "boujardga"], baseCA: 1670000 },
  { code: "SBV", nom: "Soquibat CI Bassam Ville", societe: "SCI", keywords: ["sbv", "bassam ville"], baseCA: 480000000 },
  { code: "SCD", nom: "Soquibat CI Zone4", societe: "SCI", keywords: ["scd", "zone4", "zone 4"], baseCA: 1150000000 },
  { code: "SDJ", nom: "SOQUIBAT Djebel Ouest", societe: "SOQ", keywords: ["sdj", "soquibat djebel", "djebel ouest"], baseCA: 4820000 },
  { code: "SFB", nom: "SUPERFER BOUJARDGA", societe: "SUP", keywords: ["sfb", "superfer boujardga"], baseCA: 2100000 },
  { code: "SFD", nom: "SUPERFER DJEBAL OUEST", societe: "SUP", keywords: ["sfd", "superfer djebal", "superfer djebel"], baseCA: 3250000 },
  { code: "SFH", nom: "Soquibat EL FAHS", societe: "SOQ", keywords: ["sfh", "el fahs", "fahs"], baseCA: 890000 },
  { code: "SFL", nom: "STEEL FLEET", societe: "STF", keywords: ["sfl", "steel fleet", "steel"], baseCA: 1120000 },
  { code: "SFV", nom: "SOQUIBAT Sfax Ville", societe: "SOQ", keywords: ["sfv", "sfax ville"], baseCA: 2340000 },
  { code: "SJB", nom: "Job Tunisia", societe: "SJT", keywords: ["sjb", "job tunisia"], baseCA: 410000 },
  { code: "SJD", nom: "SOQUIBAT Djebel Ouest Détail", societe: "SOQ", keywords: ["sjd", "djebel ouest detail", "detail"], baseCA: 960000 },
  { code: "SJS", nom: "Djebel Ouest Showroom", societe: "SOQ", keywords: ["sjs", "showroom"], baseCA: 1540000 },
  { code: "SKO", nom: "Soquibat CI KOUMASSI", societe: "SCI", keywords: ["sko", "koumassi"], baseCA: 870000000 },
  { code: "SMB", nom: "SOQUIBAT Menzel Bourguiba", societe: "SOQ", keywords: ["smb", "menzel bourguiba", "bourguiba"], baseCA: 1180000 },
  { code: "SMG", nom: "Soquibat MGHIRA", societe: "SOQ", keywords: ["smg", "mghira"], baseCA: 3890000 },
  { code: "SMR", nom: "SOQUIBAT Mornaguia", societe: "SOQ", keywords: ["smr", "mornaguia"], baseCA: 1340000 },
  { code: "SMT", nom: "Soquibat Menzel Tmim", societe: "SOQ", keywords: ["smt", "menzel tmim", "tmim", "temime"], baseCA: 920000 },
  { code: "SRG", nom: "Soquibat Sfax Rte Gabès", societe: "SOQ", keywords: ["srg", "rte gabes", "route gabes", "gabes"], baseCA: 1950000 },
  { code: "SRM", nom: "Soquibat Sfax Rte Mahdia", societe: "SOQ", keywords: ["srm", "rte mahdia", "route mahdia", "mahdia"], baseCA: 1780000 },
  { code: "SSF", nom: "SUPERFER SFAX", societe: "SUP", keywords: ["ssf", "superfer sfax"], baseCA: 2640000 },
  { code: "SSS", nom: "SOQUIBAT Sousse", societe: "SOQ", keywords: ["sss", "sousse"], baseCA: 2890000 },
  { code: "TAR", nom: "TUNISCO", societe: "TUN", keywords: ["tar", "tunisco"], baseCA: 1245780 },
  { code: "TIX", nom: "Djebel Ouest (TIM)", societe: "TIM", keywords: ["tix", "tim"], baseCA: 530000 }
];

// Formateur intelligent selon la devise (3 décimales pour DT, 0 pour FCFA)
const formatDevise = (montant, codeSociete) => {
  const conf = DEVISES_SOCIETES[codeSociete] || { devise: "DT", decimales: 3 };
  return new Intl.NumberFormat('fr-FR', {
    minimumFractionDigits: conf.decimales,
    maximumFractionDigits: conf.decimales
  }).format(montant) + " " + conf.devise;
};

// Variation par année
const getSimulatedCA = (baseCA, annee) => {
  if (annee === "2024") return baseCA * 0.88;
  if (annee === "2026") return baseCA * 1.12;
  return baseCA;
};

export const simulateSageX3Response = async (userQuestion, history = []) => {
  await new Promise(resolve => setTimeout(resolve, 750));
  const q = userQuestion.toLowerCase().trim();

  // 1. Salutations
  if (/^(bonjour|bonsoir|salut|hello|coucou|salam)\b/.test(q)) {
    return {
      text: "Bonjour ! Quelle analyse commerciale souhaitez-vous consulter ?",
      data: null
    };
  }

  // 2. Remerciements
  if (q.includes("merci") || q.includes("parfait") || q.includes("super") || q.includes("ok")) {
    return {
      text: "À votre service ! Avez-vous une autre question sur nos sites ou nos ventes ?",
      data: null
    };
  }

  // 3. Top Clients
  if (q.includes("client") || q.includes("meilleur") || q.includes("top")) {
    return {
      text: "Voici les principaux clients pour la période demandée :",
      data: {
        type: "table",
        title: "Top Clients SOQUIBAT GROUP",
        items: [
          { code: "CLI00142", nom: "COMPTOIR TUNISIEN DE MATERIAUX", ca: "680 450,000 DT", part: "28%" },
          { code: "CLI00089", nom: "STE GENERALE DE BATIMENT (SGB)", ca: "512 100,000 DT", part: "21%" },
          { code: "CLI00310", nom: "ENTREPRISE QUINCAILLERIE MODERNE", ca: "394 800,000 DT", part: "16%" },
          { code: "CLI00512", nom: "ETS BEN SALAH & FRERES", ca: "220 300,000 DT", part: "9%" }
        ]
      }
    };
  }

  // 4. Détection de l'année
  let annee = "2025";
  const matchAnnee = q.match(/\b(2024|2025|2026)\b/);
  if (matchAnnee) {
    annee = matchAnnee[1];
  } else {
    const lastBotMsg = [...history].reverse().find(m => m.sender === 'bot' && m.data?.annee);
    if (lastBotMsg) annee = lastBotMsg.data.annee;
  }

  // 5. Cas spécial : Côte d'Ivoire (Consolidation SCI en FCFA)
  if (q.includes("côte d'ivoire") || q.includes("cote d'ivoire") || q.includes("abidjan") || q.includes("ci")) {
    const ciSites = SITES_SAGE.filter(s => s.societe === "SCI");
    const totalCI = ciSites.reduce((acc, s) => acc + getSimulatedCA(s.baseCA, annee), 0);
    return {
      text: `Voici le chiffre d'affaires consolidé de SOQUIBAT Côte d'Ivoire (4 sites : Zone 4, Koumassi, Bassam, Bassam Ville) en ${annee} :`,
      data: {
        type: "kpi",
        site: "SOQUIBAT Côte d'Ivoire (SCI)",
        annee: annee,
        montant: formatDevise(totalCI, "SCI"),
        statut: "Consolidé 4 sites • Devise locale XOF"
      }
    };
  }

  // 6. Recherche d'un site précis
  let foundSite = SITES_SAGE.find(site =>
    site.keywords.some(kw => new RegExp(`\\b${kw}\\b`, 'i').test(q)) ||
    q.includes(site.code.toLowerCase())
  );

  // Cas spécial : Sfax (Consolidé des 5 sites de Sfax)
  if (!foundSite && q.includes("sfax")) {
    const sfaxSites = SITES_SAGE.filter(s => s.nom.toLowerCase().includes("sfax"));
    const totalSfax = sfaxSites.reduce((acc, s) => acc + getSimulatedCA(s.baseCA, annee), 0);
    return {
      text: `Voici le chiffre d'affaires consolidé des 5 sites de Sfax (SFV, SRG, SRM, MFX, SSF) en ${annee} :`,
      data: {
        type: "kpi",
        site: "SFAX (5 sites)",
        annee: annee,
        montant: formatDevise(totalSfax, "SOQ"),
        statut: "Consolidé Sfax"
      }
    };
  }

  // Cas spécial : SUPERFER
  if (!foundSite && q.includes("superfer")) {
    const supSites = SITES_SAGE.filter(s => s.societe === "SUP");
    const totalSup = supSites.reduce((acc, s) => acc + getSimulatedCA(s.baseCA, annee), 0);
    return {
      text: `Voici le chiffre d'affaires consolidé de SUPERFER (SFB, SFD, SSF) en ${annee} :`,
      data: {
        type: "kpi",
        site: "Société SUPERFER (SUP)",
        annee: annee,
        montant: formatDevise(totalSup, "SUP"),
        statut: "Consolidé 3 sites"
      }
    };
  }

  // Gestion du contexte (Question de suite)
  const isFollowUp = q.includes("et pour") || q.includes("et en") || q.match(/^(2024|2025|2026)$/);
  if (!foundSite && isFollowUp) {
    const lastBotWithSite = [...history].reverse().find(m => m.sender === 'bot' && m.data?.site);
    if (lastBotWithSite) {
      const prevCode = lastBotWithSite.data.site.split(" ")[0];
      foundSite = SITES_SAGE.find(s => s.code === prevCode);
    }
  }

  // Si site individuel trouvé (ex: TAR, SAR, ou un site de Côte d'Ivoire comme SCD)
  if (foundSite) {
    const montant = getSimulatedCA(foundSite.baseCA, annee);
    const infoSociete = DEVISES_SOCIETES[foundSite.societe];

    return {
      text: `Pour l'exercice ${annee}, le chiffre d'affaires net pour ${foundSite.nom} (${foundSite.code}) est de :`,
      data: {
        type: "kpi",
        site: `${foundSite.code} - ${foundSite.nom}`,
        annee: annee,
        montant: formatDevise(montant, foundSite.societe),
        statut: `Société ${foundSite.societe} (${infoSociete.pays}) • Ventes nettes`
      }
    };
  }

  // 7. Chiffre d'Affaires Global Groupe
  // Note de rigueur comptable : on sépare Tunisie (DT) et Côte d'Ivoire (FCFA)
  if (q.includes("ca") || q.includes("chiffre") || q.includes("vente") || q.includes("global") || q.includes("groupe")) {
    const totalTunisie = SITES_SAGE
      .filter(s => s.societe !== "SCI")
      .reduce((acc, s) => acc + getSimulatedCA(s.baseCA, annee), 0);

    const totalCI = SITES_SAGE
      .filter(s => s.societe === "SCI")
      .reduce((acc, s) => acc + getSimulatedCA(s.baseCA, annee), 0);

    return {
      text: `Voici le chiffre d'affaires consolidé pour l'exercice ${annee} :\n• Périmètre Tunisie (27 sites) : ${formatDevise(totalTunisie, "SOQ")}\n• Périmètre Côte d'Ivoire (4 sites) : ${formatDevise(totalCI, "SCI")}`,
      data: {
        type: "kpi",
        site: "Périmètre Tunisie (27 sites)",
        annee: annee,
        montant: formatDevise(totalTunisie, "SOQ"),
        statut: `Hors filiale Côte d'Ivoire (${formatDevise(totalCI, "SCI")})`
      }
    };
  }

  // 8. Incompris
  return {
    text: "Je n'ai pas identifié votre demande.",
    data: null
  };
};