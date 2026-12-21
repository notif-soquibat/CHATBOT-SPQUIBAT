CREATE OR ALTER VIEW SOQPROD.V_CLIENTS
AS
SELECT
    -- Identite et adresses
    C.BPCNUM_0    AS [Code client],                       -- Identifiant du client (cle primaire)
    C.BCGCOD_0    AS [Categorie client],                  -- Codes du dossier : PE, CLC, FRS, CIN, EX, C, STT
    CAT.BCGDES_0  AS [Libelle categorie client],          -- Intitule categorie client (jointure BPCCATEG)
    C.BPCSTA_0    AS [Actif],                             -- 1 = Non, 2 = Oui
    C.BPCNAM_0    AS [Raison sociale 1],                  -- Raison sociale
    C.CUR_0       AS [Devise],                            -- Devise par defaut
    C.YGRTARCL_0  AS [Groupe tarifaire],                  -- Code du groupe tarifaire
    C.REP_0       AS [Code representant],                 -- Representant commercial par defaut
    RP.REPNAM_0   AS [Nom representant],                  -- Nom du representant (jointure SALESREP)
    C.BPAADD_0    AS [Code adresse par defaut],           -- Code de l'adresse par defaut
    C.BPDADD_0    AS [Adresse du client livre par defaut],-- Code de l'adresse de livraison par defaut
    ADR.BPAADDLIG_0 AS [Adresse ligne 1],                 -- Adresse par defaut ligne 1 (jointure BPADDRESS)
    ADR.POSCOD_0  AS [Code postal],                       -- Code postal (jointure BPADDRESS)
    ADR.CTY_0     AS [Ville],                             -- Ville (jointure BPADDRESS)
    ADR.CRY_0     AS [Code pays],                         -- Code pays (jointure BPADDRESS)
    ADR.CRYNAM_0  AS [Pays],                              -- Nom du pays (jointure BPADDRESS)
    ADR.TEL_0     AS [Telephone],                         -- Telephone (jointure BPADDRESS)

    -- Parametres commerciaux
    C.ODL_0       AS [Une commande par livraison],        -- 1 = Non, 2 = Oui
    C.DME_0       AS [Livraison partielle],               -- Autorisee, ligne complete ou commande complete
    C.IME_0       AS [Mode facturation],                  -- 1 = fac/BL, 2 = fac/Cde soldee, 3 = fac/Cde, 4 = fac/Client livre, 5 = fac/Periode, 6 = fac/Manuelle
    C.INVPER_0    AS [Periodicite facture],               -- 1 = e la demande, 3 = Semaine, 5 = Quinzaine, 6 = Mois

    C.INVDTA_0    AS [Code element de facturation 1],     -- Premier element : Timbre si le code vaut 1
    C.INVDTAAMT_0 AS [Montant ou pourcentage 1],          -- Montant du timbre associe e INVDTA_0
    C.INVDTA_1    AS [Code element de facturation 2],     -- Deuxieme element : Transport si le code vaut 2
    C.INVDTAAMT_1 AS [Montant ou pourcentage 2],          -- Montant ou taux du transport associe e INVDTA_1
    C.INVDTA_2    AS [Code element de facturation 3],     -- Code du troisieme element de facturation
    C.INVDTAAMT_2 AS [Montant ou pourcentage 3],          -- Montant ou taux associe e INVDTA_2
    C.INVDTA_3    AS [Code element de facturation 4],     -- Code du quatrieme element de facturation
    C.INVDTAAMT_3 AS [Montant ou pourcentage 4],          -- Montant ou taux associe e INVDTA_3
    C.INVDTA_4    AS [Code element de facturation 5],     -- Cinquieme element : TVA 1 % si le code vaut 5
    C.INVDTAAMT_4 AS [Montant ou pourcentage 5],          -- Montant ou taux de la TVA 1 % associe e INVDTA_4
    C.INVDTA_5    AS [Code element de facturation 6],     -- Sixieme element : AIRSI si le code vaut 6
    C.INVDTAAMT_5 AS [Montant ou pourcentage 6],          -- Montant ou taux de l'AIRSI associe e INVDTA_5
    C.INVDTA_6    AS [Code element de facturation 7],     -- Septieme element : Imprime CI si le code vaut 7
    C.INVDTAAMT_6 AS [Montant ou pourcentage 7],          -- Montant ou taux de l'imprime CI associe e INVDTA_6
    C.INVDTA_7    AS [Code element de facturation 8],     -- Huitieme element : Timbre CI si le code vaut 8
    C.INVDTAAMT_7 AS [Montant ou pourcentage 8],          -- Montant du timbre CI associe e INVDTA_7

    -- Gestion et classification
    C.BPCTYP_0    AS [Type client],                       -- Code du type de client : 1 = Normal, 2 = Divers, 4 = Prospect
    C.CHGTYP_0    AS [Type cours],                        -- Type de cours de change (1 = type du jour)
    C.OSTCTL_0    AS [Contrele en-cours],                 -- 0 = CLB, 1 = Contrele, 2 = Libre, 3 = Bloque
    C.TSCCOD_0    AS [Secteur],                           -- Code du secteur commercial

    -- Parametres financiers
    C.BPCINV_0    AS [Client facture],                    -- Code du client e facturer
    C.BPAINV_0    AS [Adresse de facturation],            -- Code de l'adresse de facturation
    C.BPCPYR_0    AS [Client payeur],                     -- Code du client charge du reglement
    C.BPAPYR_0    AS [Adresse du payeur],                 -- Code de l'adresse du payeur
    C.BPCGRU_0    AS [Client groupe],                     -- Code du client de rattachement au groupe
    C.BPCRSK_0    AS [Client risque],                     -- Code du client suivi pour le risque et l'en-cours
    C.ACCCOD_0    AS [Code comptable],                    -- Code du parametrage comptable
    C.VACBPR_0    AS [Regime de taxe],                    -- Code du regime de taxe
    C.PTE_0       AS [Condition de paiement],             -- Code des modalites de reglement
    C.FUPTYP_0    AS [Type de relance],                   -- 0 = PFGND, 1 = Pas de relance, 2 = Par facture, 3 = Globale, 4 = Globale par niveau, 5 = Globale par delai
    C.SOIPER_0    AS [Periodicite releve echeance],       -- 1 = e la demande, 2 = Semaine, 4 = Quinzaine, 5 = Mois

    -- Creation et modification
    C.CREUSR_0    AS [Cree par],                          -- Code de l'utilisateur qui a cree la fiche client
    NULLIF(C.CREDAT_0, '1753-01-01') AS [Date de creation], -- Date de creation de la fiche client
    C.UPDUSR_0    AS [Modifie par],                       -- Code de l'utilisateur qui a effectue la derniere modification
    NULLIF(C.UPDDAT_0, '1753-01-01') AS [Date de derniere modification] -- Date de la derniere modification

FROM SOQPROD.BPCUSTOMER C
LEFT JOIN SOQPROD.BPCCATEG CAT ON CAT.BCGCOD_0 = C.BCGCOD_0
LEFT JOIN SOQPROD.SALESREP RP  ON RP.REPNUM_0  = C.REP_0
LEFT JOIN SOQPROD.BPADDRESS ADR
       ON ADR.BPATYP_0 = 1
      AND ADR.BPANUM_0 = C.BPCNUM_0
      AND ADR.BPAADD_0 = C.BPAADD_0;
GO