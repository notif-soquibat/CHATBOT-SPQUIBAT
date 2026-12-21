CREATE OR ALTER VIEW SOQPROD.V_ARTICLE_SITE
AS
SELECT
    -- Identification et gestion du stock
    ITMREF_0    AS [Code article],       -- Référence de l’article
    STOFCY_0    AS [Site de stock],      -- Site de rattachement de la fiche
    ABCCLS_0    AS [Classe ABC],         -- 1 = A, 2 = B, 3 = C, 4 = D
    STOMGTCOD_0 AS [Code gestion stock], -- 1 = Non géré, 2 = Géré, 3 = Géré en titre

    -- Qualité
    Y_NORM_0  AS [Norme qualité],         -- Norme qualité renseignée 
    QUAFLG_0  AS [Code contrôle qualité], -- 1 = Aucun, 2 = Non modifiable, 3 = Modifiable, 4 = Périodique

    -- Stock et réapprovisionnement
    SAFSTO_0    AS [Stock de sécurité],                  -- Quantité de réserve
    REOTSD_0    AS [Seuil de réapprovisionnement],       -- Niveau qui déclenche le réapprovisionnement
    MAXSTO_0    AS [Stock maximum],                      -- Niveau maximal paramétré
    REOMINQTY_0 AS [Lot minimum de réapprovisionnement], -- Quantité minimale à réapprovisionner
    REOPOL_0    AS [Code politique réappro],             -- Code de la politique paramétrée
    REOMGTCOD_0 AS [Code mode réappro],                  -- 1 = Pas de gestion, 2 = CBN, 3 = PDP, 4 = Sur seuil, 5 = Recomplètement périodique
    REOFCY_0    AS [Site de réapprovisionnement],        -- Site de réapprovisionnement paramétré
    OFS_0       AS [Délai de réapprovisionnement],       -- Délai paramétré pour l’article-site

    -- Fabrication
    MFGROU_0    AS [Gamme de fabrication],         -- Code de la gamme de fabrication
    MFGLTI_0    AS [Délai de fabrication],         -- Délai de fabrication paramétré
    MFGLOTQTY_0 AS [Lot technique de fabrication], -- Quantité du lot technique
    PLANNER_0   AS [Planificateur],                -- Code du planificateur

    -- Suivi de la fiche article-site
    CREDAT_0 AS [Date de création],              -- Date de création de la fiche
    CREUSR_0 AS [Créé par],                      -- Utilisateur ayant créé la fiche
    UPDDAT_0 AS [Date de dernière modification], -- Date de la dernière mise à jour
    UPDUSR_0 AS [Modifié par]                    -- Utilisateur ayant modifié la fiche
FROM SOQPROD.ITMFACILIT;


