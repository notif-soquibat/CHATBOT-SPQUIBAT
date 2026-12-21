CREATE OR ALTER VIEW SOQPROD.V_SORDER
AS
SELECT
    M.SOHNUM_0      AS [NUMERO COMMANDE],         -- Numero unique de la commande client (cle primaire)
    M.CPY_0         AS [CODE SOCIETE],            -- Code societe
    CPY.CPYNAM_0    AS [NOM SOCIETE],             -- Nom de la societe 
    CPY.ACCCUR_0    AS [DEVISE SOCIETE],          -- Devise comptable de la societe 
    CPY.CRY_0       AS [PAYS SOCIETE],            -- Pays de la societe 
    M.SOHTYP_0      AS [TYPE COMMANDE],           -- Code type de commande : CDS:Commande de stock, CDSP:Details Decoupage, CMC:Commande Local CI, CME:Commande Local, CMEX:Commande Export, CMX:Commande Export
    TY.TSODES_0  AS [LIBELLE TYPE COMMANDE],      -- Libelle du type de commande (jointure TABSOHTYP)
    M.SOHCAT_0      AS [CATEGORIE COMMANDE],      -- Categorie commande : 1 = Normal (types CDS, CDSP, CMC, CME + un des types export), 3 = Client isole (un type Commande Export), 2 = Pret et 4 = Marche (non utilises sur les types actuels)    
    M.SALFCY_0      AS [SITE VENTE],              -- Code site de vente
    SV.FCYNAM_0     AS [NOM SITE VENTE],          -- Nom du site de vente (jointure FACILITY)
    M.STOFCY_0      AS [SITE EXPEDITION],         -- Code site d'expedition
    SE.FCYNAM_0     AS [NOM SITE EXPEDITION],     -- Nom du site d'expedition (jointure FACILITY)
    M.CUSORDREF_0   AS [REFERENCE CLIENT],        -- Reference commande client
    M.BPCORD_0      AS [CODE CLIENT COMMANDE],    -- Code client commande (lien V_CLIENT)
    M.BPCNAM_0      AS [NOM CLIENT COMMANDE],     -- Nom du client commande
    M.BPAADD_0      AS [CODE ADRESSE LIVRAISON],  -- Code adresse de livraison
    M.BPDNAM_0      AS [NOM CLIENT LIVRE],        -- Nom du client livre
    M.BPCINV_0      AS [CODE CLIENT FACTURE],     -- Code client facture (lien V_CLIENT)
    CLF.BPCNAM_0    AS [NOM CLIENT FACTURE],      -- Nom du client facture (jointure BPCUSTOMER)
    M.BPCCRY_0      AS [PAYS COMMANDE],           -- Code pays commande
    M.BPCCTY_0      AS [VILLE COMMANDE],          -- Ville commande
    M.BPCPOSCOD_0   AS [CODE POSTAL COMMANDE],    -- Code postal commande
    M.BPDCRY_0      AS [PAYS LIVRAISON],          -- Code pays livraison
    M.BPDCTY_0      AS [VILLE LIVRAISON],         -- Ville livraison
    M.BPDPOSCOD_0   AS [CODE POSTAL LIVRAISON],   -- Code postal livraison
    M.REP_0         AS [CODE REPRESENTANT],       -- Code representant commercial 1 (lien V_REPRESENTANT)
    RP.REPNAM_0     AS [NOM REPRESENTANT],        -- Nom du representant commercial (jointure SALESREP)
    NULLIF(M.ORDDAT_0,'1753-01-01')    AS [DATE COMMANDE],            -- Date de commande
    NULLIF(M.SHIDAT_0,'1753-01-01')    AS [DATE EXPEDITION PREVUE],   -- Date d'expedition prevue
    NULLIF(M.DEMDLVDAT_0,'1753-01-01') AS [DATE LIVRAISON DEMANDEE],  -- Date de livraison demandee par le client
    NULLIF(M.CREDAT_0,'1753-01-01')    AS [DATE CREATION],            -- Date de creation de la commande
    NULLIF(M.UPDDAT_0,'1753-01-01')    AS [DATE MODIFICATION],        -- Date de derniere modification
    M.DAYLTI_0      AS [DELAI LIVRAISON JOURS],   -- Delai de livraison en jours
    M.CUR_0         AS [DEVISE COMMANDE],         -- Devise de la commande TND, EUR, USD, XOF
    M.VACBPR_0      AS [REGIME TAXE],             -- Code regime de taxe : ASS:Assujetti, ASSG:Assujetti groupe, ASSPV:Assujetti privilegie, EXO:Exoneration taxe sous entrepot, EXP:Export, NASS:Non assujetti, PRIV:Suspension de taxe, PRIVF:Suspension de taxe avec FODEC
    M.PRITYP_0      AS [TYPE PRIX],               -- Type de prix : 1 = HT, 2 = TTC
    M.PTE_0         AS [CONDITION PAIEMENT],      -- Code condition de paiement : ACCESP:Acompte en especes, CHQ00:Cheque comptant (0 jour), CHQ10:Cheque a10 jours, CHQ120:Cheque a120 jours, CHQ120FDM:Cheque a120 jours fin de mois, CHQ150:Cheque a150 jours, CHQ180:Cheque a180 jours, CHQ20:Cheque a20 jours, CHQ30:Cheque a30 jours, CHQ45:Cheque a45 jours, CHQ60:Cheque a60 jours, CHQ75:Cheque a75 jours, CHQ90:Cheque a90 jours, CHQAC:Cheque avec acompte / a la commande, COMPTANT:Paiement comptant immediat, CONDOC:Paiement contre documents, ESP000:Especes comptant (0 jour), ESP100:Especes 100 %, LCE:Lettre de change / credit (a vue), LCE90:Lettre de change / credit a90 jours, TR00:Traite a vue (0 jour), TR10:Traite a10 jours, TR30:Traite a30 jours, TR3060:Traite en 2 fois (30 et 60 jours), TRT00:Traite a vue (0 jour), TRT105:Traite a105 jours, TRT120:Traite a120 jours, TRT120FDM:Traite a120 jours fin de mois, TRT130:Traite a130 jours, TRT140FM:Traite a140 jours fin de mois, TRT150:Traite a150 jours, TRT160:Traite a160 jours, TRT180:Traite a180 jours, TRT30:Traite a30 jours, TRT45:Traite a45 jours, TRT60:Traite a60 jours, TRT90:Traite a90 jours, TRTAV:Traite avalisee (ou avec avance), TRTAV120:Traite avalisee a120 jours, VIR/CASH:Virement ou Especes, VIR00:Virement comptant (0 jour), VIR120:Virement a120 jours, VIR60:Virement a60 jours, VIR90:Virement a90 jours
    M.ORDNOT_0      AS [MONTANT HT DEVISE],       -- Montant lignes HT en devise piece
    M.ORDATI_0      AS [MONTANT TTC DEVISE],      -- Montant lignes TTC en devise piece
    M.ORDNOTL_0     AS [MONTANT HT SOCIETE],      -- Montant lignes HT en devise societe
    M.AMTTAX_0      AS [MONTANT TAXE],            -- Montant total taxe (index 0..9 en table)
    M.BASTAX_0      AS [BASE TAXABLE],            -- Base taxable (index 0..9 en table)
    M.LINNBR_0      AS [NOMBRE LIGNES],           -- Nombre total de lignes
    M.ORDSTA_0      AS [STATUT COMMANDE],         -- Etat commande : 1 = Non soldee, 2 = Soldee
    M.DLVSTA_0      AS [STATUT LIVRAISON],        -- Etat livraison : 1 = Non livree, 2 = Partiellement, 3 = Totalement
    M.INVSTA_0      AS [STATUT FACTURATION],      -- Etat facturation : 1 = Non facturee, 2 = Partiellement, 3 = Totalement
    M.CREUSR_0      AS [UTILISATEUR CREATION],    -- Code utilisateur creation
    M.YCONDITION_0  AS [MODE REGLEMENT SPEC]      -- Mode de reglement (specifique)
FROM SOQPROD.SORDER M
LEFT JOIN SOQPROD.TABSOHTYP  TY  ON TY.SOHTYP_0  = M.SOHTYP_0
LEFT JOIN SOQPROD.BPCUSTOMER CLF ON CLF.BPCNUM_0 = M.BPCINV_0
LEFT JOIN SOQPROD.SALESREP   RP  ON RP.REPNUM_0  = M.REP_0
LEFT JOIN SOQPROD.FACILITY   SV  ON SV.FCY_0     = M.SALFCY_0
LEFT JOIN SOQPROD.FACILITY   SE  ON SE.FCY_0     = M.STOFCY_0
LEFT JOIN SOQPROD.COMPANY CPY ON CPY.CPY_0 = M.CPY_0;
GO
-----------------------------------------------------------------------------------
CREATE OR ALTER VIEW SOQPROD.V_SORDERD
AS
SELECT
    -- Cle primaire
    Q.SOHNUM_0      AS [NUMERO COMMANDE],          -- Numero de commande (cle primaire partie 1, lien V_SORDER)
    Q.SOPLIN_0      AS [NUMERO LIGNE COMMANDE],    -- Numero de ligne commande (cle primaire partie 2)
    Q.SOQSEQ_0      AS [SEQUENCE LIGNE COMMANDE],  -- Numero de sequence echeancier ligne (cle primaire partie 3)

    -- Liens livraison
    Q.SDHNUM_0      AS [NUMERO LIVRAISON],         -- Numero du bon de livraison associe (lien V_SDELIVERY / V_SDELIVERYD)
    Q.SDDLIN_0      AS [NUMERO LIGNE LIVRAISON],   -- Numero de ligne du bon de livraison associe (lien V_SDELIVERYD)

    -- Contexte commande
    Q.CPY_0         AS [CODE SOCIETE],             -- Code societe
    S.SOHTYP_0      AS [TYPE COMMANDE],            -- Code type de commande (depuis SORDER)
    TY.TSODES_0  AS [LIBELLE TYPE COMMANDE],    -- Libelle du type de commande (jointure TABSOHTYP)
    P.SOHCAT_0      AS [CATEGORIE COMMANDE],       -- Categorie commande : 1 = Normal, 2 = Pret, 3 = Client isole, 4 = Marche
    Q.SALFCY_0      AS [SITE VENTE],               -- Code site de vente
    SV.FCYNAM_0     AS [NOM SITE VENTE],           -- Nom du site de vente (jointure FACILITY)
    Q.STOFCY_0      AS [SITE EXPEDITION],          -- Code site d'expedition
    SE.FCYNAM_0     AS [NOM SITE EXPEDITION],      -- Nom du site d'expedition (jointure FACILITY)
    Q.BPCORD_0      AS [CODE CLIENT COMMANDE],     -- Code client commande (lien V_CLIENT)
    CLC.BPCNAM_0    AS [NOM CLIENT COMMANDE],      -- Nom du client commande (jointure BPCUSTOMER)
    P.BPCINV_0      AS [CODE CLIENT FACTURE],      -- Code client facture
    CLF.BPCNAM_0    AS [NOM CLIENT FACTURE],       -- Nom du client facture (jointure BPCUSTOMER)
    Q.BPAADD_0      AS [CODE ADRESSE LIVRAISON],   -- Code adresse de livraison
    P.REP1_0        AS [CODE REPRESENTANT],        -- Code representant commercial 1
    RP.REPNAM_0     AS [NOM REPRESENTANT],         -- Nom du representant commercial (jointure SALESREP)
    S.CUR_0         AS [DEVISE COMMANDE],          -- Devise de la commande (depuis SORDER)

    -- Article
    Q.ITMREF_0      AS [REFERENCE ARTICLE],        -- Code reference de l'article (lien V_ARTICLE)
    P.ITMDES_0      AS [DESIGNATION ARTICLE],      -- Designation article sur la commande
    P.ITMDES1_0     AS [DESIGNATION ARTICLE STD],  -- Designation article standard
    P.ITMREFBPC_0   AS [REFERENCE ARTICLE CLIENT], -- Reference article chez le client
    I.TSICOD_0      AS [CODE FAMILLE ARTICLE],     -- Code famille statistique article 1 (jointure ITMMASTER)
    I.TSICOD_1      AS [CODE SOUS FAMILLE ARTICLE],-- Code sous-famille statistique article 2 (jointure ITMMASTER)
    P.LINTYP_0      AS [TYPE LIGNE],               -- Type de ligne (menu 423)
    P.FOCFLG_0      AS [LIGNE GRATUITE],           -- Indicateur ligne gratuite (menu 439)

    -- Dates et statut
    NULLIF(Q.ORDDAT_0,'1753-01-01')    AS [DATE COMMANDE],            -- Date de commande
    NULLIF(Q.SHIDAT_0,'1753-01-01')    AS [DATE EXPEDITION PREVUE],   -- Date d'expedition prevue
    NULLIF(Q.DEMDLVDAT_0,'1753-01-01') AS [DATE LIVRAISON DEMANDEE],  -- Date de livraison demandee
    NULLIF(Q.EXTDLVDAT_0,'1753-01-01') AS [DATE LIVRAISON PREVUE],    -- Date de livraison prevue
    Q.SOQSTA_0      AS [STATUT LIGNE],             -- Etat ligne : 1 = En attente, 2 = En cours + retard / Ferme, 3 = Soldee
    NULLIF(Q.CCLDAT_0,'1753-01-01')    AS [DATE SOLDE LIGNE],         -- Date de solde de la ligne

    -- Unites
    P.SAU_0         AS [UNITE VENTE],              -- Unite de vente (UV)
    P.STU_0         AS [UNITE STOCK],              -- Unite de stock (US)
    P.SAUSTUCOE_0   AS [COEFFICIENT UV US],        -- Coefficient de conversion UV vers US

    -- Quantites
    Q.ORIQTY_0      AS [QUANTITE INITIALE UV],     -- Quantite commandee initiale (UV)
    Q.QTY_0         AS [QUANTITE COMMANDEE UV],    -- Quantite commandee actuelle (UV)
    Q.SHTQTY_0      AS [QUANTITE RUPTURE UV],      -- Quantite en rupture de stock (UV)
    Q.ALLQTY_0      AS [QUANTITE ALLOUEE UV],      -- Quantite allouee (UV)
    Q.DLVQTY_0      AS [QUANTITE LIVREE UV],       -- Quantite deja livree (UV)
    Q.INVQTY_0      AS [QUANTITE FACTUREE UV],     -- Quantite deja facturee (UV)
    Q.TDLQTY_0      AS [QUANTITE RESTANTE UV],     -- Quantite restante a livrer (UV)
    Q.QTYSTU_0      AS [QUANTITE COMMANDEE US],    -- Quantite commandee (US)
    Q.DSPLINWEI_0   AS [POIDS TOTAL LIGNE],        -- Poids total de la ligne

    -- Prix et marge
    P.GROPRI_0      AS [PRIX BRUT UNITAIRE],       -- Prix brut unitaire
    P.PRIREN_0      AS [ORIGINE PRIX],             -- Motif ou origine du tarif
    P.DISCRGVAL1_0  AS [REMISE FRAIS 1],           -- Valeur remise ou frais 1
    P.DISCRGVAL2_0  AS [REMISE FRAIS 2],           -- Valeur remise ou frais 2
    P.DISCRGVAL3_0  AS [REMISE FRAIS 3],           -- Valeur remise ou frais 3
    P.NETPRI_0      AS [PRIX NET UNITAIRE],        -- Prix net unitaire
    P.NETPRINOT_0   AS [PRIX NET HT],              -- Prix net unitaire HT en devise piece
    P.NETPRIATI_0   AS [PRIX NET TTC],             -- Prix net unitaire TTC
    P.CPRPRI_0      AS [PRIX REVIENT UNITAIRE],    -- Prix de revient unitaire (devise societe)
    (P.NETPRINOT_0 - P.CPRPRI_0) * Q.QTY_0 AS [MARGE LIGNE HT],  -- Marge brute HT = (prix net HT - prix de revient) x quantite commandee

    -- Taxes
    P.VAT_0         AS [CODE TAXE 1],              -- Code taxe TVA 1
    P.VAT_1         AS [CODE TAXE 2],              -- Code taxe TVA 2
    P.VAT_2         AS [CODE TAXE 3],              -- Code taxe TVA 3
    P.VACITM_0      AS [NIVEAU TAXE ARTICLE 1],    -- Niveau taxe article 1
    P.VACITM_1      AS [NIVEAU TAXE ARTICLE 2],    -- Niveau taxe article 2
    P.VACITM_2      AS [NIVEAU TAXE ARTICLE 3],    -- Niveau taxe article 3
    Q.RATTAXLIN_0   AS [TAUX TAXE LIGNE],          -- Taux de taxe (%) de la ligne
    Q.BASTAXLIN_0   AS [MONTANT TAXABLE LIGNE],    -- Montant taxable de la ligne

    -- Champs specifiques
    Q.YNETPRI_0     AS [PRIX NET SAISI SPEC],      -- Prix net saisi (specifique)
    Q.YSTKDIS_0     AS [STOCK DISPONIBLE SPEC],    -- Stock disponible au moment de la commande (specifique)
    Q.YREM1_0       AS [REMISE 1 SPEC],            -- Remise 1 (specifique)
    Q.YREM2_0       AS [REMISE 2 SPEC],            -- Remise 2 (specifique)
    Q.YREM3_0       AS [REMISE 3 SPEC],            -- Remise 3 (specifique)
    Q.X3DTYPE_0     AS [TYPE PORTE SPEC],          -- Type de porte (menu 6660)
    Q.X3DDIM_0      AS [DIMENSION PORTE SPEC],     -- Dimension de porte (menu 6661)
    P.CREUSR_0      AS [UTILISATEUR CREATION]      -- Code utilisateur creation
FROM SOQPROD.SORDERQ Q
LEFT JOIN SOQPROD.SORDERP P
       ON P.SOHNUM_0 = Q.SOHNUM_0
      AND P.SOPLIN_0 = Q.SOPLIN_0
LEFT JOIN SOQPROD.SORDER     S   ON S.SOHNUM_0   = Q.SOHNUM_0
LEFT JOIN SOQPROD.TABSOHTYP  TY  ON TY.SOHTYP_0  = S.SOHTYP_0
LEFT JOIN SOQPROD.ITMMASTER  I   ON I.ITMREF_0   = Q.ITMREF_0
LEFT JOIN SOQPROD.BPCUSTOMER CLC ON CLC.BPCNUM_0 = Q.BPCORD_0
LEFT JOIN SOQPROD.BPCUSTOMER CLF ON CLF.BPCNUM_0 = P.BPCINV_0
LEFT JOIN SOQPROD.SALESREP   RP  ON RP.REPNUM_0  = P.REP1_0
LEFT JOIN SOQPROD.FACILITY   SV  ON SV.FCY_0     = Q.SALFCY_0
LEFT JOIN SOQPROD.FACILITY   SE  ON SE.FCY_0     = Q.STOFCY_0
LEFT JOIN SOQPROD.COMPANY CPY ON CPY.CPY_0 = Q.CPY_0;

GO