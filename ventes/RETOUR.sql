CREATE OR ALTER VIEW SOQPROD.V_SRETURN
AS
SELECT
    M.SRHNUM_0      AS [NUMERO RETOUR],               -- Numero unique du retour client (cle primaire)
    M.SRHTYP_0      AS [TYPE RETOUR],                 -- Code type de retour
    NULLIF(M.RTNDAT_0,'1753-01-01') AS [DATE RETOUR], -- Date du retour
    M.CPY_0         AS [CODE SOCIETE],                -- Code societe
    M.STOFCY_0      AS [SITE RECEPTION],              -- Site de stock qui recoit la marchandise
    M.BPCORD_0      AS [CODE CLIENT],                 -- Code client (lien V_CLIENTS)

FROM SOQPROD.SRETURN M
GO

CREATE OR ALTER VIEW SOQPROD.V_SRETURND
AS
SELECT
    D.SRHNUM_0      AS [NUMERO RETOUR],               -- Numero du retour (lien V_SRETURN)
    D.SRDLIN_0      AS [NUMERO LIGNE RETOUR],         -- Numero de ligne du retour
   
    NULLIF(H.RTNDAT_0,'1753-01-01') AS [DATE RETOUR], -- Date du retour (depuis SRETURN)


    D.SDHNUM_0      AS [NUMERO LIVRAISON],            -- Numero du BL d'origine (lien V_SDELIVERY)
    D.SDDLIN_0      AS [NUMERO LIGNE LIVRAISON],      -- Ligne du BL d'origine (lien V_SDELIVERYD)
    NULLIF(SDH.SHIDAT_0,'1753-01-01') AS [DATE EXPEDITION BL], -- Date d'expedition du BL

    D.SIHNUM_0      AS [NUMERO AVOIR],                -- Avoir cree pour la ligne (a confirmer dans GESADI)


    D.ITMREF_0      AS [REFERENCE ARTICLE],           -- Code article (lien V_ARTICLE)
    D.RTNREN_0      AS [MOTIF RETOUR],                -- Code motif du retour

    D.SAU_0         AS [UNITE VENTE],                 -- Unite de vente (UV)
    D.QTY_0         AS [QUANTITE RETOURNEE UV],       -- Quantite retournee en unite de vente
    D.SAUSTUCOE_0   AS [COEFFICIENT UNITE STOCK],     -- Conversion UV vers US
    D.STU_0         AS [UNITE STOCK],                 -- Unite de stock (US)
    D.QTY_0 * D.SAUSTUCOE_0 AS [QUANTITE RETOURNEE US], -- Quantite en unite de stock (calculee)
    D.NETPRI_0      AS [PRIX NET HT],                 -- Prix net unitaire HT
    D.QTY_0 * D.NETPRI_0 AS [MONTANT HT RETOUR],      -- Montant HT calcule (quantite x prix net)
    SDH.CUR_0       AS [DEVISE]                       -- Devise du BL d'origine

FROM SOQPROD.SRETURND D
GO