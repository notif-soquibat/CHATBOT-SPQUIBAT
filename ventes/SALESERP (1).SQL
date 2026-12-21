CREATE OR ALTER VIEW SOQPROD.V_SALESREP
AS
SELECT
    REPNUM_0 AS [Code représentant],                -- Clé du représentant
    REPNAM_0 AS [Nom du représentant],              -- Nom du commercial
    CREDAT_0 AS [Date de création],                  -- Création de la fiche
    CREUSR_0 AS [Créé par],                          -- Code du créateur
    UPDDAT_0 AS [Date de dernière modification],     -- Dernière mise à jour
    UPDUSR_0 AS [Modifié par]                        -- Code du dernier modificateur
FROM SOQPROD.SALESREP ;
GO