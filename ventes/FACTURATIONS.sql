CREATE OR ALTER VIEW SOQPROD.V_SINVOICE
AS
SELECT
    M.NUM_0         AS [NUMERO FACTURE],           -- Numero unique de la facture ou avoir (cle primaire)
    M.CPY_0         AS [CODE SOCIETE],             -- Code societe
    CPY.CPYNAM_0    AS [NOM SOCIETE],                 -- Nom de la societe 
    CPY.ACCCUR_0    AS [DEVISE SOCIETE],              -- Devise comptable de la societe 
    CPY.CRY_0       AS [PAYS SOCIETE],                -- Pays de la societe 
    M.FCY_0         AS [SITE FINANCIER],           -- Code site de facturation
    SF.FCYNAM_0      AS [NOM SITE FINANCIER],  -- Nom du site financier (jointure FACILITY)
    M.SIVTYP_0      AS [TYPE FACTURE],             -- Code type de facture de vente
    M.INVTYP_0      AS [CATEGORIE FACTURE],        -- Categorie piece : 1 = Facture, 2 = Avoir, 3 = Note de debit, 4 = Note de credit, 5 = Facture proforma
    M.BPR_0         AS [CODE CLIENT FACTURE],      -- Code client facture (lien V_CLIENT)
    M.BPRNAM_0      AS [NOM CLIENT FACTURE],       -- Raison sociale du client facture
    V.REP_0         AS [CODE REPRESENTANT],        -- Code representant commercial 1 (lien V_REPRESENTANT)
    RP.REPNAM_0      AS [NOM REPRESENTANT],  -- Nom du representant commercial (jointure SALESREP)
    NULLIF(M.ACCDAT_0,'1753-01-01') AS [DATE COMPTABLE],   -- Date comptable de la facture
    NULLIF(M.CREDAT_0,'1753-01-01') AS [DATE CREATION],    -- Date de creation de la facture
    M.CUR_0         AS [DEVISE FACTURE],           -- Devise de la facture TND, EUR, USD, XOF
    M.BPRPAY_0      AS [CODE TIERS PAYEUR],        -- Code tiers payeur
    M.BPYCRY_0      AS [PAYS TIERS PAYEUR],        -- Code pays du tiers payeur
    M.PTE_0         AS [CONDITION PAIEMENT],       -- Code condition de paiement : ACCESP:Acompte en especes, CHQ00:Cheque comptant (0 jour), CHQ10:Cheque a10 jours, CHQ120:Cheque a120 jours, CHQ120FDM:Cheque a120 jours fin de mois, CHQ150:Cheque a150 jours, CHQ180:Cheque a180 jours, CHQ20:Cheque a20 jours, CHQ30:Cheque a30 jours, CHQ45:Cheque a45 jours, CHQ60:Cheque a60 jours, CHQ75:Cheque a75 jours, CHQ90:Cheque a90 jours, CHQAC:Cheque avec acompte / a la commande, COMPTANT:Paiement comptant immediat, CONDOC:Paiement contre documents, ESP000:Especes comptant (0 jour), ESP100:Especes 100 %, LCE:Lettre de change / credit (a vue), LCE90:Lettre de change / credit a90 jours, TR00:Traite a vue (0 jour), TR10:Traite a10 jours, TR30:Traite a30 jours, TR3060:Traite en 2 fois (30 et 60 jours), TRT00:Traite a vue (0 jour), TRT105:Traite a105 jours, TRT120:Traite a120 jours, TRT120FDM:Traite a120 jours fin de mois, TRT130:Traite a130 jours, TRT140FM:Traite a140 jours fin de mois, TRT150:Traite a150 jours, TRT160:Traite a160 jours, TRT180:Traite a180 jours, TRT30:Traite a30 jours, TRT45:Traite a45 jours, TRT60:Traite a60 jours, TRT90:Traite a90 jours, TRTAV:Traite avalisee (ou avec avance), TRTAV120:Traite avalisee a120 jours, VIR/CASH:Virement ou Especes, VIR00:Virement comptant (0 jour), VIR120:Virement a120 jours, VIR60:Virement a60 jours, VIR90:Virement a90 jours
    M.VAC_0         AS [REGIME TAXE],              -- Code regime de taxe : ASS:Assujetti, ASSG:Assujetti groupe, ASSPV:Assujetti privilegie, EXO:Exoneration taxe sous entrepot, EXP:Export, NASS:Non assujetti, PRIV:Suspension de taxe, PRIVF:Suspension de taxe avec FODEC
    M.STA_0         AS [STATUT FACTURE],           -- Etat validation : 1 = Non validee (N), 2 = Inutilisee (I), 3 = Validee (V)
    M.INVNUM_0      AS [NUMERO FACTURE ORIGINE],   -- Numero de facture d'origine rattachee pour un avoir
    M.SNS_0         AS [SENS FACTURE],             -- Sens comptable : 1 = Facture (positif), -1 = Avoir (negatif)
    M.AMTATI_0      AS [MONTANT TTC DEVISE],       -- Montant total TTC en devise de la piece (lignes + frais + taxes), NON signe
    M.AMTNOT_0      AS [MONTANT HT DEVISE],        -- Montant total HT en devise de la piece (lignes + frais), NON signe
    M.AMTNOTL_0     AS [MONTANT HT SOCIETE],       -- Montant total HT en devise societe (lignes + frais), NON signe
    M.AMTATIL_0     AS [MONTANT TTC SOCIETE],      -- Montant total TTC en devise societe (lignes + frais + taxes), NON signe
    M.SNS_0 * M.AMTNOT_0   AS [MONTANT HT DEVISE SIGNE],    -- Montant HT en devise piece, SIGNE (avoir = negatif) : a utiliser pour les totaux
    M.SNS_0 * M.AMTATI_0   AS [MONTANT TTC DEVISE SIGNE],   -- Montant TTC en devise piece, SIGNE
    M.SNS_0 * M.AMTNOTL_0  AS [MONTANT HT SOCIETE SIGNE],   -- Montant HT en devise societe, SIGNE : a utiliser pour le chiffre d'affaires
    M.SNS_0 * M.AMTATIL_0  AS [MONTANT TTC SOCIETE SIGNE],  -- Montant TTC en devise societe, SIGNE
    M.TAX_0         AS [CODE TAXE 1],              -- Code taxe 1 (index 0..9 en table)
    M.BASTAX_0      AS [BASE TAXABLE 1],           -- Base taxable 1 en devise piece (index 0..9 en table)
    M.AMTTAX_0      AS [MONTANT TAXE 1],           -- Montant de taxe 1 en devise piece (index 0..9 en table)
    M.EXEAMTTAX_0   AS [MONTANT EXONERE 1],        -- Montant exonere de taxe 1 (index 0..9 en table)
    M.BPAINV_0      AS [CODE ADRESSE FACTURATION], -- Code adresse de facturation du client
    M.POSCOD_0      AS [CODE POSTAL CLIENT],       -- Code postal du client facture
    M.CTY_0         AS [VILLE CLIENT],             -- Ville du client facture
    M.CRY_0         AS [PAYS CLIENT],              -- Code pays du client facture
    M.FIY_0         AS [EXERCICE COMPTABLE],       -- Exercice comptable
    M.PER_0         AS [PERIODE COMPTABLE],        -- Periode comptable
    M.CREUSR_0      AS [UTILISATEUR CREATION],     -- Code utilisateur creation
    NULLIF(M.YDATREC_0,'1753-01-01') AS [DATE RECOUVREMENT SPEC],  -- Date de recouvrement (specifique)
    M.YFACGL_0      AS [FACTURE GLOBALE SPEC],     -- Facture globale (specifique) : 1 = Non, 2 = Oui
    M.YCONDITION_0  AS [MODE REGLEMENT SPEC],      -- Mode de reglement (specifique)
    M.X3BANK_0      AS [COMPTE BANCAIRE SPEC]      -- Code compte bancaire societe pour reglement
FROM SOQPROD.SINVOICE M
LEFT JOIN SOQPROD.SINVOICEV V  ON V.NUM_0     = M.NUM_0
LEFT JOIN SOQPROD.SALESREP  RP ON RP.REPNUM_0 = V.REP_0
LEFT JOIN SOQPROD.FACILITY  SF ON SF.FCY_0    = M.FCY_0
 LEFT JOIN SOQPROD.COMPANY CPY ON CPY.CPY_0 = M.CPY_0;
GO

CREATE OR ALTER VIEW SOQPROD.V_SINVOICED
AS
SELECT
    D.NUM_0         AS [NUMERO FACTURE],              -- Numero de la facture ou avoir (cle primaire , lien V_SINVOICE)
    D.SIDLIN_0      AS [NUMERO LIGNE FACTURE],        -- Numero de ligne de la facture (cle primaire)
    D.CPY_0         AS [CODE SOCIETE],                -- Code societe
    D.SALFCY_0      AS [SITE VENTE],                  -- Code site de vente
    SV.FCYNAM_0      AS [NOM SITE VENTE],  -- Nom du site de vente (jointure FACILITY)
    D.BPCINV_0      AS [CODE CLIENT FACTURE],         -- Code client facture (lien V_CLIENT)
    CLF.BPCNAM_0     AS [NOM CLIENT FACTURE],  -- Nom du client facture (jointure BPCUSTOMER)

    H.STA_0         AS [STATUT FACTURE],              -- Etat validation (depuis SINVOICE) : 1 = Non validee, 2 = Inutilisee, 3 = Validee
    H.INVTYP_0      AS [CATEGORIE FACTURE],           -- Categorie piece (depuis SINVOICE) : 1 = Facture, 2 = Avoir, 3 = Note de debit, 4 = Note de credit, 5 = Facture proforma
    H.SNS_0         AS [SENS FACTURE],                -- Sens comptable (depuis SINVOICE) : 1 = Facture (positif), -1 = Avoir (negatif)
    NULLIF(H.ACCDAT_0,'1753-01-01') AS [DATE COMPTABLE], -- Date comptable de la facture (depuis SINVOICE)
    H.CUR_0         AS [DEVISE FACTURE],              -- Devise de la facture TND, EUR, USD, XOF

    D.SOHNUM_0      AS [NUMERO COMMANDE],             -- Numero de la commande client d'origine (lien V_SORDER)
    D.SOPLIN_0      AS [NUMERO LIGNE COMMANDE],       -- Numero de ligne de la commande client d'origine (lien V_SORDERD)
    D.SDHNUM_0      AS [NUMERO LIVRAISON],            -- Numero du bon de livraison d'origine (lien V_SDELIVERY)
    D.SDDLIN_0      AS [NUMERO LIGNE LIVRAISON],      -- Numero de ligne du bon de livraison d'origine (lien V_SDELIVERYD)
    D.ITMREF_0      AS [REFERENCE ARTICLE],           -- Code reference de l'article (lien V_ARTICLE)
    D.ITMDES_0      AS [DESIGNATION ARTICLE],         -- Designation article sur la facture
    D.REP1_0        AS [CODE REPRESENTANT 1],         -- Code representant commercial 1 (lien V_REPRESENTANT)
    RP.REPNAM_0      AS [NOM REPRESENTANT 1],  -- Nom du representant commercial (jointure SALESREP)
    D.GROPRI_0      AS [PRIX BRUT UNITAIRE],          -- Prix unitaire brut avant remises et frais en unite de vente (SAU)
    D.NETPRINOT_0   AS [PRIX NET HT],                 -- Prix unitaire net HT (devise piece)
    D.CPRPRI_0      AS [PRIX REVIENT UNITAIRE],       -- Prix de revient unitaire (devise societe)
    D.DISCRGVAL1_0  AS [REMISE FRAIS 1],              -- Valeur 1 de remise ou frais sur la ligne
    D.DISCRGVAL2_0  AS [REMISE FRAIS 2],              -- Valeur 2 de remise ou frais sur la ligne
    D.VAT_0         AS [CODE TAXE 1],                 -- Code taxe TVA 1 de la ligne (index 0..2 en table)

    D.AMTNOTLIN_0   AS [MONTANT HT LIGNE],            -- Montant total HT de la ligne en devise piece, NON signe
    D.AMTATILIN_0   AS [MONTANT TTC LIGNE],           -- Montant total TTC de la ligne en devise piece, NON signe
    H.SNS_0 * D.AMTNOTLIN_0                         AS [MONTANT HT LIGNE SIGNE],          -- Montant HT de la ligne en devise piece, SIGNE (avoir = negatif)
    D.BASTAXLIN_0   AS [MONTANT TAXABLE LIGNE],       -- Montant taxable 1 de la ligne (index 0..5 en table)
    D.RATTAXLIN_0   AS [TAUX TAXE LIGNE],             -- Taux de taxe (%) de la ligne
    D.AMTTAXLIN_0   AS [MONTANT TAXE LIGNE],          -- Montant de taxe 1 de la ligne (index 0..2 en table)

    D.QTY_0         AS [QUANTITE FACTUREE UV],        -- Quantite facturee en unite de vente (SAU), NON signee
    D.QTYSTU_0      AS [QUANTITE FACTUREE US],        -- Quantite facturee en unite de stock (STU)
    H.SNS_0 * D.QTY_0    AS [QUANTITE FACTUREE UV SIGNEE], -- Quantite facturee en unite de vente (SAU), SIGNEE (avoir = negatif) : a utiliser pour les totaux
    H.SNS_0 * D.QTYSTU_0 AS [QUANTITE FACTUREE US SIGNEE], -- Quantite facturee en unite de stock (STU), SIGNEE (avoir = negatif) : a utiliser pour les totaux
    D.SAU_0         AS [UNITE VENTE],                 -- Code unite de vente (UV)
    NULLIF(D.INVDAT_0,'1753-01-01') AS [DATE FACTURE],-- Date de la facture
    D.TSICOD_0      AS [CODE FAMILLE ARTICLE],        -- Code famille statistique article 1 (index 0..4 en table)
    D.TSICOD_1      AS [CODE SOUS FAMILLE ARTICLE],   -- Code sous-famille statistique article 2 (index 0..4 en table)
    D.LINTYP_0      AS [TYPE LIGNE],                  -- Type ligne : 1 = Normale, 2 = Compose kit, 3 = Composant kit, 4 = Option kit, 5 = Variante kit, 6 = Compose nomenclature, 7 = Composant nomenclature, 8 = Option nomenclature, 9 = Variante nomenclature, 10 (T) = Sous-traite, 11 (S) = Service, 12 (M) = Matiere fournie, 13 (F) = Service forfaitaire
    D.FOCFLG_0      AS [LIGNE GRATUITE],              -- Gratuite : 1 = Non (payant), 2 = Origine (declencheur gratuit), 3 = Oui (ligne gratuite)
    D.CREUSR_0      AS [UTILISATEUR CREATION],        -- Code utilisateur creation
    D.YREM1_0       AS [REMISE 1 SPEC],               -- Remise 1 (specifique)
    D.YREM2_0       AS [REMISE 2 SPEC],               -- Remise 2 (specifique)
    D.YREM3_0       AS [REMISE 3 SPEC],               -- Remise 3 (specifique)
    D.YMARGE_0      AS [TAUX MARGE SPEC]              -- Taux de marge en % (specifique)
FROM SOQPROD.SINVOICED D
LEFT JOIN SOQPROD.SINVOICE   H   ON H.NUM_0      = D.NUM_0
LEFT JOIN SOQPROD.BPCUSTOMER CLF ON CLF.BPCNUM_0 = D.BPCINV_0
LEFT JOIN SOQPROD.FACILITY   SV  ON SV.FCY_0     = D.SALFCY_0
LEFT JOIN SOQPROD.SALESREP   RP  ON RP.REPNUM_0  = D.REP1_0
LEFT JOIN SOQPROD.ITMMASTER  I   ON I.ITMREF_0   = D.ITMREF_0
LEFT JOIN SOQPROD.COMPANY CPY ON CPY.CPY_0 = D.CPY_0;
GO