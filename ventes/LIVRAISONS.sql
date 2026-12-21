CREATE OR ALTER VIEW SOQPROD.V_SDELIVERY
AS
SELECT
    M.SDHNUM_0      AS [NUMERO LIVRAISON],          -- Numero unique du bon de livraison (cle primaire)
    M.CPY_0         AS [CODE SOCIETE],              -- Code societe
    CPY.CPYNAM_0    AS [NOM SOCIETE],                 -- Nom de la societe 
    CPY.ACCCUR_0    AS [DEVISE SOCIETE],              -- Devise comptable de la societe 
    CPY.CRY_0       AS [PAYS SOCIETE],                -- Pays de la societe 
    M.SALFCY_0      AS [SITE VENTE],                -- Code site de vente
    SV.FCYNAM_0     AS [NOM SITE VENTE],            -- Nom du site de vente (jointure FACILITY)
    M.STOFCY_0      AS [SITE EXPEDITION],           -- Code site d'expedition
    SE.FCYNAM_0     AS [NOM SITE EXPEDITION],       -- Nom du site d'expedition (jointure FACILITY)
    M.SDHCAT_0      AS [CATEGORIE LIVRAISON],       -- Categorie de livraison : 1 = Normal, 2 = Pret, 3 = Sous-traitance, 4 = Client isole
    M.SIHNUM_0      AS [NUMERO FACTURE],            -- Numero de la facture liee (lien V_SINVOICE)
    M.BPCORD_0      AS [CODE CLIENT COMMANDE],      -- Code client commande (lien V_CLIENT)
    CLC.BPCNAM_0    AS [NOM CLIENT COMMANDE],       -- Nom du client commande (jointure BPCUSTOMER)
    M.BPCINV_0      AS [CODE CLIENT FACTURE],       -- Code client facture (lien V_CLIENT)
    CLF.BPCNAM_0    AS [NOM CLIENT FACTURE],        -- Nom du client facture (jointure BPCUSTOMER)
    M.BPDNAM_0      AS [NOM CLIENT LIVRE],          -- Nom du client livre
    M.BPAADD_0      AS [CODE ADRESSE LIVRAISON],    -- Code adresse de livraison
    M.BPDADDLIG_0   AS [ADRESSE LIVRAISON LIGNE1],  -- Ligne 1 d'adresse de livraison (index 0..2 en table)
    M.BPDPOSCOD_0   AS [CODE POSTAL LIVRAISON],     -- Code postal de livraison
    M.BPDCTY_0      AS [VILLE LIVRAISON],           -- Ville de livraison
    M.BPDSAT_0      AS [REGION LIVRAISON],          -- Etat ou region de livraison
    M.BPDCRY_0      AS [PAYS LIVRAISON],            -- Code pays de livraison
    M.REP_0         AS [CODE REPRESENTANT],         -- Code representant commercial 1 (lien V_REPRESENTANT)
    RP.REPNAM_0     AS [NOM REPRESENTANT],          -- Nom du representant commercial (jointure SALESREP)

    NULLIF(M.SHIDAT_0,'1753-01-01') AS [DATE EXPEDITION],    -- Date d'expedition
    NULLIF(M.DLVDAT_0,'1753-01-01') AS [DATE LIVRAISON],     -- Date de livraison
    M.DAYLTI_0      AS [DELAI LIVRAISON JOURS],     -- Delai de livraison en jours
    NULLIF(M.CREDAT_0,'1753-01-01') AS [DATE CREATION],      -- Date de creation du bon de livraison
    NULLIF(M.UPDDAT_0,'1753-01-01') AS [DATE MODIFICATION],  -- Date de derniere modification

    M.CUR_0         AS [DEVISE LIVRAISON],          -- Devise du bon de livraison EUR, TND, USD, XOF
    M.VACBPR_0         AS [REGIME TAXE],               -- Code regime de taxe : ASS:Assujetti, ASSG:Assujetti groupe, ASSPV:Assujetti privilegie, EXO:Exoneration taxe sous entrepot, EXP:Export, NASS:Non assujetti, PRIV:Suspension de taxe, PRIVF:Suspension de taxe avec FODEC
    M.PTE_0         AS [CONDITION PAIEMENT],        -- Code condition de paiement : ACCESP:Acompte en especes, CHQ00:Cheque comptant (0 jour), CHQ10:Cheque a10 jours, CHQ120:Cheque a120 jours, CHQ120FDM:Cheque a120 jours fin de mois, CHQ150:Cheque a150 jours, CHQ180:Cheque a180 jours, CHQ20:Cheque a20 jours, CHQ30:Cheque a30 jours, CHQ45:Cheque a45 jours, CHQ60:Cheque a60 jours, CHQ75:Cheque a75 jours, CHQ90:Cheque a90 jours, CHQAC:Cheque avec acompte / a la commande, COMPTANT:Paiement comptant immediat, CONDOC:Paiement contre documents, ESP000:Especes comptant (0 jour), ESP100:Especes 100 %, LCE:Lettre de change / credit (a vue), LCE90:Lettre de change / credit a90 jours, TR00:Traite a vue (0 jour), TR10:Traite a10 jours, TR30:Traite a30 jours, TR3060:Traite en 2 fois (30 et 60 jours), TRT00:Traite a vue (0 jour), TRT105:Traite a105 jours, TRT120:Traite a120 jours, TRT120FDM:Traite a120 jours fin de mois, TRT130:Traite a130 jours, TRT140FM:Traite a140 jours fin de mois, TRT150:Traite a150 jours, TRT160:Traite a160 jours, TRT180:Traite a180 jours, TRT30:Traite a30 jours, TRT45:Traite a45 jours, TRT60:Traite a60 jours, TRT90:Traite a90 jours, TRTAV:Traite avalisee (ou avec avance), TRTAV120:Traite avalisee a120 jours, VIR/CASH:Virement ou Especes, VIR00:Virement comptant (0 jour), VIR120:Virement a120 jours, VIR60:Virement a60 jours, VIR90:Virement a90 jours

    M.INVPER_0      AS [PERIODICITE FACTURATION],   -- Periodicite de facturation (menu local 406)
    M.PRITYP_0      AS [TYPE PRIX],                 -- Type de prix : 1 = HT, 2 = TTC

    M.DLVNOT_0      AS [MONTANT HT DEVISE],         -- Montant total livre HT en devise piece
    M.DLVATI_0      AS [MONTANT TTC DEVISE],        -- Montant total livre TTC en devise piece
    M.DLVNOTL_0     AS [MONTANT HT SOCIETE],        -- Montant total livre HT en devise societe
    M.DLVATIL_0     AS [MONTANT TTC SOCIETE],       -- Montant total livre TTC en devise societe
    M.GROWEI_0      AS [POIDS BRUT TOTAL],          -- Poids brut total

    M.INVFLG_0      AS [STATUT FACTURATION],        -- Bon de livraison facture : 1 = Non, 2 = Oui
    M.RTNSTA_0      AS [STATUT RETOUR],             -- Etat retour : 1 = Non retourne, 2 = Partiellement retourne, 3 = Totalement retourne
    M.CREUSR_0      AS [UTILISATEUR CREATION],      -- Code utilisateur creation
    M.YCONDITION_0  AS [MODE REGLEMENT SPEC]        -- Mode de reglement (specifique)
FROM SOQPROD.SDELIVERY M
LEFT JOIN SOQPROD.BPCUSTOMER CLC ON CLC.BPCNUM_0 = M.BPCORD_0
LEFT JOIN SOQPROD.BPCUSTOMER CLF ON CLF.BPCNUM_0 = M.BPCINV_0
LEFT JOIN SOQPROD.SALESREP   RP  ON RP.REPNUM_0  = M.REP_0
LEFT JOIN SOQPROD.FACILITY   SV  ON SV.FCY_0     = M.SALFCY_0
LEFT JOIN SOQPROD.FACILITY   SE  ON SE.FCY_0     = M.STOFCY_0
LEFT JOIN SOQPROD.COMPANY CPY ON CPY.CPY_0 = M.CPY_0;
GO

CREATE OR ALTER VIEW SOQPROD.V_SDELIVERYD
AS
SELECT
    -- Cle primaire
    D.SDHNUM_0      AS [NUMERO LIVRAISON],            -- Numero du bon de livraison (cle primaire partie 1, lien V_SDELIVERY)
    D.SDDLIN_0      AS [NUMERO LIGNE LIVRAISON],      -- Numero de ligne du bon de livraison (cle primaire partie 2)

    -- Lien commande d'origine
    D.SOHNUM_0      AS [NUMERO COMMANDE],             -- Numero de la commande client d'origine (lien V_SORDER / V_SORDERD)
    D.SOPLIN_0      AS [NUMERO LIGNE COMMANDE],       -- Numero de ligne de la commande client d'origine (lien V_SORDERD)
    D.SOQSEQ_0      AS [SEQUENCE LIGNE COMMANDE],     -- Numero de sequence de la ligne commande d'origine (lien V_SORDERD)

    -- Article
    D.ITMREF_0      AS [REFERENCE ARTICLE],           -- Code reference de l'article (lien V_ARTICLE)
    D.ITMDES_0      AS [DESIGNATION ARTICLE],         -- Designation article sur le bon de livraison
    D.TSICOD_0      AS [CODE FAMILLE ARTICLE],        -- Code famille statistique article 1 (index 0..4 en table)
    D.TSICOD_1      AS [CODE SOUS FAMILLE ARTICLE],   -- Code sous-famille statistique article 2 (index 0..4 en table)
    D.LINTYP_0      AS [TYPE LIGNE],                  -- Type ligne : 1 = Normale, 2 = Compose kit, 3 = Composant kit, 4 = Option kit, 5 = Variante kit, 6 = Compose nomenclature, 7 = Composant nomenclature, 8 = Option nomenclature, 9 = Variante nomenclature, 10 (T) = Sous-traite, 11 (S) = Service, 12 (M) = Matiere fournie, 13 (F) = Service forfaitaire
    D.FOCFLG_0      AS [LIGNE GRATUITE],              -- Gratuite : 1 = Non (payant), 2 = Origine (declencheur gratuit), 3 = Oui (ligne gratuite)

    -- Date propre a la ligne
    NULLIF(S.ORDDAT_0,'1753-01-01')    AS [DATE COMMANDE],            -- Date de commande

    -- Quantites
    D.QTY_0         AS [QUANTITE LIVREE UV],          -- Quantite livree en unite de vente (SAU)
    D.QTYSTU_0      AS [QUANTITE LIVREE US],          -- Quantite livree en unite de stock (STU)
    D.RTNQTY_0      AS [QUANTITE RETOURNEE UV],       -- Quantite retournee en unite de vente (SAU)
    D.RTNQTYSTU_0   AS [QUANTITE RETOURNEE US],       -- Quantite retournee en unite de stock (STU)
    D.SAU_0         AS [UNITE VENTE],                 -- Code unite de vente (ex: ML, UN)
    D.DSPLINWEI_0   AS [POIDS TOTAL LIGNE],           -- Poids total de la ligne

    -- Prix et marge
    D.GROPRI_0      AS [PRIX BRUT UNITAIRE],          -- Prix unitaire brut en unite de vente (SAU)
    D.NETPRINOT_0   AS [PRIX NET HT],                 -- Prix unitaire net HT (devise piece)
    D.NETPRIATI_0   AS [PRIX NET TTC],                -- Prix unitaire net TTC (devise piece)
    D.CPRPRI_0      AS [PRIX REVIENT UNITAIRE],       -- Prix de revient unitaire (devise societe)
    (D.NETPRINOT_0 - D.CPRPRI_0) * D.QTY_0 AS [MARGE LIGNE HT],  -- Marge brute HT de la ligne = (prix net HT - prix de revient) x quantite livree
    D.DISCRGVAL1_0  AS [REMISE FRAIS 1],              -- Valeur 1 de remise ou frais sur la ligne
    D.DISCRGVAL2_0  AS [REMISE FRAIS 2],              -- Valeur 2 de remise ou frais sur la ligne

    -- Taxes
    D.VAT_0         AS [CODE TAXE 1],                 -- Code taxe TVA 1 de la ligne (index 0..2 en table)
    D.RATTAXLIN_0   AS [TAUX TAXE LIGNE],             -- Taux de taxe (%) de la ligne
    D.BASTAXLIN_0   AS [MONTANT TAXABLE LIGNE],       -- Montant taxable de la ligne (index 0..5 en table)

    -- Champs specifiques
    D.YREM1_0       AS [REMISE 1 SPEC],               -- Remise 1 (specifique)
    D.YREM2_0       AS [REMISE 2 SPEC],               -- Remise 2 (specifique)
    D.YREM3_0       AS [REMISE 3 SPEC],               -- Remise 3 (specifique)
    D.YMARGE_0      AS [TAUX MARGE SPEC]              -- Taux de marge en % (specifique)
FROM SOQPROD.SDELIVERYD D
LEFT JOIN SOQPROD.SDELIVERY  H   ON H.SDHNUM_0   = D.SDHNUM_0
LEFT JOIN SOQPROD.SORDER     S   ON S.SOHNUM_0   = D.SOHNUM_0
LEFT JOIN SOQPROD.BPCUSTOMER CLC ON CLC.BPCNUM_0 = H.BPCORD_0
LEFT JOIN SOQPROD.BPCUSTOMER CLF ON CLF.BPCNUM_0 = H.BPCINV_0
LEFT JOIN SOQPROD.SALESREP   RP  ON RP.REPNUM_0  = H.REP_0
LEFT JOIN SOQPROD.FACILITY   SV  ON SV.FCY_0     = H.SALFCY_0
LEFT JOIN SOQPROD.FACILITY   SE  ON SE.FCY_0     = H.STOFCY_0
LEFT JOIN SOQPROD.ITMMASTER  I   ON I.ITMREF_0   = D.ITMREF_0
LEFT JOIN SOQPROD.COMPANY CPY ON CPY.CPY_0 = H.CPY_0;
GO