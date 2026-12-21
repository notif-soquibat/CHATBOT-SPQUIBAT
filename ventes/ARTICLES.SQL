CREATE OR ALTER VIEW SOQPROD.V_ARTICLE
AS
SELECT
    -- Identification
    A.ITMREF_0      AS [Article],                         -- Reference unique de l'article (cle primaire, lien V_SINVOICED)
    A.ITMDES1_0     AS [Intitule],                        -- Designation principale
    A.ITMDES2_0     AS [Designation 2],                   -- Designation complementaire
    A.TCLCOD_0      AS [Categorie article],               -- Code de la categorie article 
    C.TCLDES_0      AS [Intitule categorie],              -- Intitule categorie article 
    A.ITMSTA_0      AS [Statut article],                  -- 1 = Actif, 2 = elaboration, 3 = En rupture, 4 = Non renouvele, 5 = Perime, 6 = Non utilisable
    CASE A.ITMSTA_0
        WHEN 1 THEN 'Actif'
        WHEN 2 THEN 'elaboration'
        WHEN 3 THEN 'En rupture'
        WHEN 4 THEN 'Non renouvele'
        WHEN 5 THEN 'Perime'
        WHEN 6 THEN 'Non utilisable'
        ELSE CAST(A.ITMSTA_0 AS varchar(10))
    END             AS [Libelle statut article],          -- Libelle statut article 
    A.Y_SPEART_0    AS [Code type article],               -- Code type article / specifique standard
    A.YNVDES_0      AS [Nouvelle designation],            -- Indique si la designation est nouvelle (Oui/Non)
    A.TSICOD_0      AS [Stat. 1 article],                 -- Code famille statistique 1 (table diverse 20)
    A.TSICOD_1      AS [Stat. 2 article],                 -- Code famille statistique 2 (table diverse 21)
    A.ABCCLSA_0     AS [Classe ABC],                      -- Classe ABC article
    A.Y_PERE_0      AS [Article pere],                    -- Indique si l'article est un article pere (Oui/Non)
    A.YRAL_0        AS [RAL],                             -- Code de couleur RAL

    -- Poids et epaisseur
    A.YEPAIS_0      AS [epaisseur (mm)],                  -- epaisseur en mm 
    A.YPDTHE_0      AS [Poids theorique],                 -- Poids theorique 
    A.YPDBAS_0      AS [Poids bascule MDJ],               -- Poids bascule 

    -- Tarif et remise
    A.YCATTAR_0     AS [Code categorie tarif 620],        -- Code categorie tarif (table diverse 620)
    A.YGRARTAR_0    AS [Code groupe tarifaire 6000],      -- Code groupe tarifaire (table diverse 6000)
    A.YREMISE_0     AS [Remise],                          -- Valeur de remise renseignee sur la fiche article
    S.BASPRI_0      AS [Prix base vente],                 -- Prix de base fiche vente (jointure ITMSALES)
    S.MINPRI_0      AS [Prix minimum vente],              -- Prix minimum autorise (jointure ITMSALES)
    S.THEPRI_0      AS [Prix theorique vente],            -- Prix theorique (jointure ITMSALES)

    -- Gestion du stock
    A.STOMGTCOD_0   AS [Gestion stock],                   -- Menu local 215 : 1 = Art non gere, 2 = Article gere, 3 = Art gere titre
    A.STDFLG_0      AS [Mode gestion],                    -- Menu local 297 : 1 = Pas de gestion, 2 = A l'affaire, 3 = Sur stock, 4 = A la commande
    A.NEGSTO_0      AS [Stock negatif autorise],          -- 1 = Non, 2 = Oui
    A.LOTMGTCOD_0   AS [Gestion lot],                     -- Menu local 2711 : 1 = Pas de gestion, 2 = Lot facultatif, 3 = Lot (obligatoire), 4 = Lot et sous-lot
    A.EXYMGTCOD_0   AS [Gestion recontrole peremption],
    A.DLU_0         AS [Coefficient DLU],
    -- Unites
    A.STU_0         AS [Unite de stock],                  -- Unite de reference pour les quantites en stock
    A.DTY_0         AS [Densite],                         -- Rapport entre la masse et le volume
    A.WEU_0         AS [Unite de poids],                  -- Unite utilisee pour exprimer le poids
    A.VOU_0         AS [Unite de volume],                 -- Unite utilisee pour exprimer le volume
    A.PUU_0         AS [Unite achat],                     -- Unite utilisee pour les achats
    A.PUUSTUCOE_0   AS [Coef UA-US],                      -- Conversion de l'unite d'achat vers l'unite de stock
    A.SAU_0         AS [Unite vente],                     -- Unite utilisee pour les ventes
    A.SAUSTUCOE_0   AS [Coef UV-US],                      -- Conversion de l'unite de vente vers l'unite de stock
    A.DACSAUCOE_0   AS [Coef UV-US modifiable],           -- 1 = Non, 2 = Oui
    A.SSU_0         AS [Unite statistique],               -- Unite utilisee pour les statistiques
    A.SSUSTUCOE_0   AS [Coef Ustat-US],                   -- Conversion de l'unite statistique vers l'unite de stock
    A.EEU_0         AS [Unite supplementaire DEB],        -- Unite supplementaire utilisee pour la declaration d'echanges de biens
    A.EEUSTUCOE_0   AS [Coef UE-US],                      -- Conversion de l'unite supplementaire DEB vers l'unite de stock

    -- Comptabilite
    A.ACCCOD_0      AS [Code comptable],                  -- Code utilise pour determiner les comptes de l'article
    A.VACITM_0      AS [Niveau de taxe 1],                -- Premier code de niveau de taxe de l'article

    -- Creation et modification
    A.CREUSR_0      AS [Cree par],                        -- Code de l'utilisateur qui a cree la fiche
    NULLIF(A.CREDAT_0, '1753-01-01') AS [Date de creation],            -- Date de creation de la fiche
    A.UPDUSR_0      AS [Modifie par],                     -- Code de l'utilisateur qui a effectue la derniere modification
    NULLIF(A.UPDDAT_0, '1753-01-01') AS [Date de derniere modification] -- Date de la derniere modification de la fiche

FROM SOQPROD.ITMMASTER A
LEFT JOIN SOQPROD.ITMCATEG C ON C.TCLCOD_0 = A.TCLCOD_0 AND C.STOFCY_0 = ''
LEFT JOIN SOQPROD.ITMSALES S ON S.ITMREF_0 = A.ITMREF_0;
GO