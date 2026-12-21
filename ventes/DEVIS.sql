CREATE OR ALTER VIEW SOQPROD.V_ENTETE_DEVIS
AS
SELECT
    -- En-tête du devis
    SQH.SQHNUM_0 AS [Numéro devis],            -- Numéro unique du devis
    SQH.SQHTYP_0 AS [Type devis],              -- Code du type de devis
    SQH.CPY_0 AS [Société],                    -- Code de la société qui établit le devis
    SQH.SALFCY_0 AS [Site vente],              -- Code du site de vente
    SQH.QUODAT_0 AS [Date devis],              -- Date commerciale du devis
    SQH.BPCORD_0 AS [Code client],             -- Code du client ou du prospect destinataire du devis
    BPC.BPCNAM_0 AS [Raison sociale fiche client],
    SQH.CUR_0 AS [Devise devis],               -- Code de la devise du devis

    -- Adresse de commande
    SQH.BPAORD_0 AS [Code adresse commande],        -- Code de l’adresse de commande sélectionnée
    SQH.BPCADDLIG_0 AS [Adresse commande ligne 1],   -- Première ligne de l’adresse de commande
    SQH.BPCADDLIG_1 AS [Adresse commande ligne 2],   -- Deuxième ligne de l’adresse de commande
    SQH.BPCADDLIG_2 AS [Adresse commande ligne 3],   -- Troisième ligne de l’adresse de commande
    SQH.BPCPOSCOD_0 AS [Code postal commande],       -- Code postal de l’adresse de commande
    SQH.BPCCTY_0 AS [Ville commande],               -- Ville de l’adresse de commande
    SQH.BPCCRY_0 AS [Code pays commande],           -- Code du pays de commande
    SQH.BPCCRYNAM_0 AS [Pays commande],             -- Nom du pays de commande

    -- Adresse de livraison
    SQH.BPAADD_0 AS [Code adresse livraison],          -- Code de l’adresse de livraison prévue
    SQH.BPDNAM_0 AS [Raison sociale livraison],        -- Raison sociale du destinataire de la livraison
    SQH.BPDADDLIG_0 AS [Adresse livraison ligne 1],    -- Première ligne de l’adresse de livraison
    SQH.BPDADDLIG_1 AS [Adresse livraison ligne 2],    -- Deuxième ligne de l’adresse de livraison
    SQH.BPDADDLIG_2 AS [Adresse livraison ligne 3],    -- Troisième ligne de l’adresse de livraison
    SQH.BPDPOSCOD_0 AS [Code postal livraison],        -- Code postal de l’adresse de livraison
    SQH.BPDCTY_0 AS [Ville livraison],                -- Ville de l’adresse de livraison
    SQH.BPDCRY_0 AS [Code pays livraison],            -- Code du pays de livraison
    SQH.BPDCRYNAM_0 AS [Pays livraison],              -- Nom du pays de livraison
 
    -- Gestion
    SQH.STOFCY_0 AS [Site expédition],        -- Code du site prévu pour l’expédition
    SQH.REP_0 AS [Code représentant 1],      -- Code du premier représentant commercial du devis
    SQH.VACBPR_0 AS [Code régime taxe],      -- Code du régime de taxe
    SQH.PRITYP_0 AS [Code type prix HT TTC],  -- Code indiquant si les prix des articles sont exprimés en HT ou en TTC
    SQH.VLYDAT_0 AS [Date validité],          -- Date limite de validité de l’offre

    -- Création et dernière modification
    SQH.CREUSR_0 AS [Utilisateur création],                -- Code de l’utilisateur qui a créé le devis
    SQH.CREDAT_0 AS [Date création],                       -- Date d’enregistrement initial du devis
    SQH.CREDATTIM_0 AS [Date heure création],               -- Horodatage de la création
    SQH.UPDUSR_0 AS [Utilisateur dernière modification],   -- Code du dernier utilisateur ayant modifié le devis
    SQH.UPDDAT_0 AS [Date dernière modification],          -- Date de la dernière modification
    SQH.UPDDATTIM_0 AS [Date heure dernière modification], -- Horodatage de la dernière modification

    -- Condition de paiement
    SQH.PTE_0 AS [Code condition paiement],  -- Code condition de paiement :  ACCESP:Acompte en espèces, CHQ00:Chèque comptant (0 jour), CHQ10:Chèque à 10 jours, CHQ120:Chèque à 120 jours, CHQ120FDM:Chèque à 120 jours fin de mois, CHQ150:Chèque à 150 jours, CHQ180:Chèque à 180 jours, CHQ20:Chèque à 20 jours, CHQ30:Chèque à 30 jours, CHQ45:Chèque à 45 jours, CHQ60:Chèque à 60 jours, CHQ75:Chèque à 75 jours, CHQ90:Chèque à 90 jours, CHQAC:Chèque avec acompte / à la commande, COMPTANT:Paiement comptant immédiat, CONDOC:Paiement contre documents, ESP000:Espèces comptant (0 jour), ESP100:Espèces 100 %, LCE:Lettre de change / crédit (à vue), LCE90:Lettre de change / crédit à 90 jours, TR00:Traite à vue (0 jour), TR10:Traite à 10 jours, TR30:Traite à 30 jours, TR3060:Traite en 2 fois (30 et 60 jours), TRT00:Traite à vue (0 jour), TRT105:Traite à 105 jours, TRT120:Traite à 120 jours, TRT120FDM:Traite à 120 jours fin de mois, TRT130:Traite à 130 jours, TRT140FM:Traite à 140 jours fin de mois, TRT150:Traite à 150 jours, TRT160:Traite à 160 jours, TRT180:Traite à 180 jours, TRT30:Traite à 30 jours, TRT45:Traite à 45 jours, TRT60:Traite à 60 jours, TRT90:Traite à 90 jours, TRTAV:Traite avalisée (ou avec avance), TRTAV120:Traite avalisée à 120 jours, VIR/CASH:Virement ou Espèces, VIR00:Virement comptant (0 jour), VIR120:Virement à 120 jours, VIR60:Virement à 60 jours, VIR90:Virement à 90 jours

    -- Éléments de facturation, positions 1 à 8
    SQH.INVDTA_0    AS [Code élément fact 1],    -- Position 1 : Timbre si le code vaut 1
    SQH.INVDTAAMT_0 AS [Valeur élément fact 1],  -- Montant ou taux du Timbre si INVDTA_0 = 1
    SQH.INVDTATYP_0 AS [Type élément fact 1],    -- Type de valeur du Timbre si INVDTA_0 = 1

    SQH.INVDTA_1    AS [Code élément fact 2],    -- Position 2 : Transport si le code vaut 2
    SQH.INVDTAAMT_1 AS [Valeur élément fact 2],  -- Montant ou taux du Transport si INVDTA_1 = 2
    SQH.INVDTATYP_1 AS [Type élément fact 2],    -- Type de valeur du Transport si INVDTA_1 = 2

    SQH.INVDTA_2    AS [Code élément fact 3],    -- Position 3 : Frais si le code vaut 3
    SQH.INVDTAAMT_2 AS [Valeur élément fact 3],  -- Montant ou taux des Frais si INVDTA_2 = 3
    SQH.INVDTATYP_2 AS [Type élément fact 3],    -- Type de valeur des Frais si INVDTA_2 = 3

    SQH.INVDTA_3    AS [Code élément fact 4],    -- Position 4 : FODEC si le code vaut 4
    SQH.INVDTAAMT_3 AS [Valeur élément fact 4],  -- Montant ou taux du FODEC si INVDTA_3 = 4
    SQH.INVDTATYP_3 AS [Type élément fact 4],    -- Type de valeur du FODEC si INVDTA_3 = 4

    SQH.INVDTA_4    AS [Code élément fact 5],    -- Position 5 : TVA 1 % si le code vaut 5
    SQH.INVDTAAMT_4 AS [Valeur élément fact 5],  -- Montant ou taux de la TVA 1 % si INVDTA_4 = 5
    SQH.INVDTATYP_4 AS [Type élément fact 5],    -- Type de valeur de la TVA 1 % si INVDTA_4 = 5

    SQH.INVDTA_5    AS [Code élément fact 6],    -- Position 6 : AIRSI si le code vaut 6
    SQH.INVDTAAMT_5 AS [Valeur élément fact 6],  -- Montant ou taux de l'AIRSI si INVDTA_5 = 6
    SQH.INVDTATYP_5 AS [Type élément fact 6],    -- Type de valeur de l'AIRSI si INVDTA_5 = 6

    SQH.INVDTA_6    AS [Code élément fact 7],    -- Position 7 : Imprimé CI si le code vaut 7
    SQH.INVDTAAMT_6 AS [Valeur élément fact 7],  -- Montant ou taux de l'Imprimé CI si INVDTA_6 = 7
    SQH.INVDTATYP_6 AS [Type élément fact 7],    -- Type de valeur de l'Imprimé CI si INVDTA_6 = 7

    SQH.INVDTA_7    AS [Code élément fact 8],    -- Position 8 : Timbre CI si le code vaut 8
    SQH.INVDTAAMT_7 AS [Valeur élément fact 8],  -- Montant ou taux du Timbre CI si INVDTA_7 = 8
    SQH.INVDTATYP_7 AS [Type élément fact 8],    -- Type de valeur du Timbre CI si INVDTA_7 = 8

    -- Marge et valorisation
    SQH.YPFMPRC_0 AS [Marge pourcentage],  -- Pourcentage de marge affiché sur le devis
    SQH.QUONOT_0 AS [Total HT lignes],     -- Total HT des lignes avant les éléments de facturation
    SQH.QUOINVNOT_0 AS [Valorisation HT],  -- Total HT après prise en compte des éléments de facturation
    SQH.QUOINVATI_0 AS [Valorisation TTC]  -- Total TTC du devis dans sa devise
FROM SOQPROD.SQUOTE AS SQH
LEFT JOIN SOQPROD.SQUOTED AS SQD
    ON SQD.SQHNUM_0 = SQH.SQHNUM_0
LEFT JOIN SOQPROD.ITMFACILIT AS ITF
   AND ITF.STOFCY_0 = SQD.STOFCY_0;
LEFT JOIN SOQPROD.BPCUSTOMER AS BPC
    ON BPC.BPCNUM_0 = SQH.BPCORD_0;
GO
CREATE OR ALTER VIEW SOQPROD.V_LIGNES_DEVIS
AS
SELECT
    -- Ligne de devis
    L.SQHNUM_0  AS [Numéro de devis],   -- Numéro du devis auquel appartient la ligne
    A.ITMREF_0  AS [Article],          -- Référence de l’article issue de la fiche ITMMASTER
    L.ITMDES_0  AS [Désignation],      -- Désignation de l’article enregistrée sur la ligne
    L.YSTA_0    AS [Statut],           -- Statut enregistré sur la ligne de devis
    L.YSTKDIS_0 AS [Stock Dispo],      -- Quantité de stock disponible indiquée sur la ligne
    L.STOFCY_0  AS [Site exp],         -- Code du site d’expédition de la ligne
    L.YSAUF_0   AS [UVF],              -- Code de l’unité de vente fictive
    L.YWEIF_0   AS [Poids fiche],      -- Poids fiche enregistré sur la ligne
    L.YQTYF_0   AS [Quantité fictive],  -- Quantité exprimée en unité de vente fictive
    L.QTY_0     AS [Quantité],         -- Quantité enregistrée sur la ligne de devis
    L.STU_0     AS [US],               -- Code de l’unité de stock

    -- Prix, remise et marge
    L.GROPRI_0     AS [Prix brut],       -- Prix unitaire brut avant remises
    L.YNETPRI_0    AS [Prix net saisi],  -- Prix net saisi sur la ligne de devis
    L.YMARGE_0     AS [Marge %],         -- Pourcentage de marge enregistré sur la ligne
    L.DISCRGVAL1_0 AS [Remise],          -- Valeur de la première remise
    L.NETPRI_0     AS [Prix net],        -- Prix unitaire net après remises et frais
    L.CPRPRI_0     AS [Prix revient],    -- Prix de revient unitaire
    L.NETPRINOT_0 - L.CPRPRI_0 * L.QTY_0 AS [Marge unitaire], -- Prix net HT moins le prix de revient multiplié par la quantité
    L.YPHTF_0      AS [Prix net HT UVF], -- Prix net hors taxes par unité de vente fictive
    L.YPTTF_0      AS [Prix net TT UVF], -- Prix net toutes taxes comprises par unité de vente fictive
    L.FOCFLG_0     AS [Gratuit],         -- Indicateur de gratuité de la ligne (1 = Non)
    L.SOHNUM_0     AS [No commande],     -- Numéro de commande enregistré sur la ligne de devis
    L.YPAQU_0      AS [Qté Paquet],      -- Quantité par paquet indiquée sur la ligne

    -- Création et dernière modification de la ligne
    L.CREDAT_0 AS [Date de création],              -- Date de création de la ligne
    L.CREUSR_0 AS [Créé par],                     -- Code de l’utilisateur qui a créé la ligne
    L.UPDDAT_0 AS [Date de dernière modification], -- Date de la dernière modification de la ligne
    L.UPDUSR_0 AS [Modifié par]                   -- Code du dernier utilisateur ayant modifié la ligne
FROM SOQPROD.SQUOTED AS L
LEFT JOIN SOQPROD.SQUOTE AS E
    ON E.SQHNUM_0 = L.SQHNUM_0
LEFT JOIN SOQPROD.SORDER AS C
    ON C.SOHNUM_0 = L.SOHNUM_0
LEFT JOIN SOQPROD.ITMMASTER AS A
    ON A.ITMREF_0 = L.ITMREF_0;
GO