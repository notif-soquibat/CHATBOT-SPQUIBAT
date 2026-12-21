

USE x3v12soq;
GO


CREATE OR ALTER VIEW SOQPROD.VW_LLM_FACTURATION_ENTETE
AS
SELECT
    
    H.NUM_0                                         AS Numero_Facture,
    H.SIVTYP_0                                      AS Code_Type_Facture,
    H.INVTYP_0                                      AS Code_Categorie_Facture,
    H.SNS_0                                         AS Sens_Facture_Avoir, -- 1 = Facture, -1 = Avoir
    CASE H.SNS_0
        WHEN 1  THEN 'Facture'
        WHEN -1 THEN 'Avoir'
        ELSE 'Autre'
    END                                             AS Type_Piece,
    'Validée / Comptabilisée'                       AS Statut_Comptable,
    HV.INVSTA_0                                     AS Statut_Facture_Vente,

    
    HV.INVDAT_0                                     AS Date_Facture,
    H.ACCDAT_0                                      AS Date_Comptable,
    YEAR(HV.INVDAT_0)                               AS Annee_Facture,
    MONTH(HV.INVDAT_0)                              AS Mois_Facture,

    
    H.CPY_0                                         AS Code_Societe,
    H.FCY_0                                         AS Site_Financier,
    HV.SALFCY_0                                     AS Site_Vente,
    HV.STOFCY_0                                     AS Site_Expedition,

    
    H.BPR_0                                         AS Code_Tiers_Facture,
    H.BPRNAM_0                                      AS Nom_Tiers_Facture,
    HV.BPCINV_0                                     AS Code_Client_Facture,
    HV.BPINAM_0                                     AS Nom_Client_Facture,
    HV.BPCORD_0                                     AS Code_Client_Commande,
    HV.BPCGRU_0                                     AS Code_Client_Groupe,
    HV.BPDCRY_0                                     AS Pays_Livraison,
    HV.BPDCTY_0                                     AS Ville_Livraison,

    
    HV.REP_0                                        AS Representant_1,
    HV.REP_1                                        AS Representant_2,

    
    H.CUR_0                                         AS Devise_Piece,
    H.RATMLT_0                                      AS Taux_Change_Multiplicateur,
    H.RATDIV_0                                      AS Taux_Change_Diviseur,

   
    CAST(H.AMTNOT_0  * H.SNS_0 AS DECIMAL(18, 3))   AS CA_HT_Net_Devise_Piece,
    CAST(H.AMTNOTL_0 * H.SNS_0 AS DECIMAL(18, 3))   AS CA_HT_Net_Societe,
    CAST(H.AMTATI_0  * H.SNS_0 AS DECIMAL(18, 3))   AS CA_TTC_Net_Devise_Piece,
    CAST(H.AMTATIL_0 * H.SNS_0 AS DECIMAL(18, 3))   AS CA_TTC_Net_Societe,

   
    HV.SIHORI_0                                     AS Origine_Facture,
    HV.SIHORINUM_0                                  AS Numero_Document_Origine

FROM SOQPROD.SINVOICE AS H
INNER JOIN SOQPROD.SINVOICEV AS HV
    ON HV.NUM_0 = H.NUM_0
WHERE H.ORIMOD_0 = 5
  AND H.STA_0 = 3;
GO


CREATE OR ALTER VIEW SOQPROD.VW_LLM_FACTURATION_LIGNES
AS
SELECT
   
    D.NUM_0                                         AS Numero_Facture,
    D.SIDLIN_0                                      AS Numero_Ligne,
    H.SNS_0                                         AS Sens_Facture_Avoir,
    CASE H.SNS_0
        WHEN 1  THEN 'Facture'
        WHEN -1 THEN 'Avoir'
        ELSE 'Autre'
    END                                             AS Type_Piece,

    HV.INVDAT_0                                     AS Date_Facture,
    H.ACCDAT_0                                      AS Date_Comptable,
    YEAR(HV.INVDAT_0)                               AS Annee_Facture,
    MONTH(HV.INVDAT_0)                              AS Mois_Facture,
    H.CPY_0                                         AS Code_Societe,
    HV.SALFCY_0                                     AS Site_Vente,
    HV.BPCINV_0                                     AS Code_Client_Facture,
    HV.BPINAM_0                                     AS Nom_Client_Facture,

    
    D.ITMREF_0                                      AS Code_Article,
    D.ITMDES1_0                                     AS Designation_Article,
    D.SAU_0                                         AS Unite_Vente,
    CAST(D.QTY_0    * H.SNS_0 AS DECIMAL(18, 3))    AS Quantite_Facturee_Nette,
    CAST(D.QTYSTU_0 * H.SNS_0 AS DECIMAL(18, 3))    AS Quantite_Stock_Nette,

   
    H.CUR_0                                         AS Devise_Piece,
    D.GROPRI_0                                      AS Prix_Brut_Unitaire,
    D.NETPRI_0                                      AS Prix_Net_Unitaire,
    D.CPRPRI_0                                      AS Prix_Revient_Unitaire,
    CAST(D.AMTNOTLIN_0 * H.SNS_0 AS DECIMAL(18, 3)) AS CA_HT_Net_Devise_Piece_Ligne,
    CAST(D.AMTATILIN_0 * H.SNS_0 AS DECIMAL(18, 3)) AS CA_TTC_Net_Devise_Piece_Ligne,
    CAST(
        CAST(D.AMTNOTLIN_0 AS DECIMAL(18, 4)) * H.SNS_0
        * CASE WHEN ISNULL(H.RATMLT_0, 0) = 0 THEN 1.0 ELSE CAST(H.RATMLT_0 AS DECIMAL(18, 6)) END
        / CASE WHEN ISNULL(H.RATDIV_0, 0) = 0 THEN 1.0 ELSE CAST(H.RATDIV_0 AS DECIMAL(18, 6)) END
        AS DECIMAL(18, 3)
    )                                               AS CA_HT_Net_Societe_Ligne,
    CAST(
        CAST(D.AMTATILIN_0 AS DECIMAL(18, 4)) * H.SNS_0
        * CASE WHEN ISNULL(H.RATMLT_0, 0) = 0 THEN 1.0 ELSE CAST(H.RATMLT_0 AS DECIMAL(18, 6)) END
        / CASE WHEN ISNULL(H.RATDIV_0, 0) = 0 THEN 1.0 ELSE CAST(H.RATDIV_0 AS DECIMAL(18, 6)) END
        AS DECIMAL(18, 3)
    )                                               AS CA_TTC_Net_Societe_Ligne,
    CAST(D.PFM_0 * H.SNS_0 AS DECIMAL(18, 3))       AS Marge_Nette_Societe_Ligne,

  
    D.REP1_0                                        AS Representant_1_Ligne,
    D.REP2_0                                        AS Representant_2_Ligne,

    D.SOHNUM_0                                      AS Numero_Commande,
    D.SDHNUM_0                                      AS Numero_Bon_Livraison,
    D.SRHNUM_0                                      AS Numero_Retour_Origine

FROM SOQPROD.SINVOICED AS D
INNER JOIN SOQPROD.SINVOICE AS H
    ON H.NUM_0 = D.NUM_0
INNER JOIN SOQPROD.SINVOICEV AS HV
    ON HV.NUM_0 = H.NUM_0
WHERE H.ORIMOD_0 = 5
  AND H.STA_0 = 3;





