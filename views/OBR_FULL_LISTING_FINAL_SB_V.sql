--------------------------------------------------------
--  DDL for View OBR_FULL_LISTING_FINAL_SB_V
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."OBR_FULL_LISTING_FINAL_SB_V" ("CAMPAIGN_ID", "CAMPAIGN_NAME", "VOYAGE", "CG_CROWN_GRILL", "SV_SABATINI", "KU_KAI_SUSI", "HV_HORIZON", "ZV_PIZZERIA", "BV_BOYOU_CAFE", "FU_FONDUE", "KS_CRAB_SHACK", "HP_HOT_POT", "GA_GASTRO_PUB", "S1_SALTY_DOG", "S3_CURTIS_STONE", "PH_PHOTO", "JS_JEWELRY", "GS_BOUTIQUES", "BS_SALON_SPA", "TB_CHEF_TABLE", "GV_STRELING_STEAKHOUSE", "HA_HARMONY_CANTONESE", "BQ_PLANKS_BBQ", "EA_STEAMERS", "WN_WINEMAKER_DINNER", "LA_FRENCH_BISTRO", "SB_SPA_SPL_TREAT", "FT_FITNESS", "TW_TEETH_WHITENING", "BE_BODY_SERVICES", "BI_RETAIL_SERVICES", "BH_FACIAL_SERVICES", "AP_ACUPUNCTURE", "BO_MEDISPA", "TH_THERMAL_PKG", "S2_SHOP_SHIPPING", "T2_SHOP_TAX", "LX_LUXURY_BRAND") AS 
  SELECT ofl.campaign_id,
       ofl.campaign_name,
       ofl.voyage,
       SUM(CASE
             WHEN ob_type_cd_id = 1 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) cg_crown_grill,
       SUM(CASE
             WHEN ob_type_cd_id = 2 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) sv_sabatini,
       SUM(CASE
             WHEN ob_type_cd_id = 3 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) ku_kai_susi,
       SUM(CASE
             WHEN ob_type_cd_id = 4 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) hv_horizon,
       SUM(CASE
             WHEN ob_type_cd_id = 5 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) zv_pizzeria,
       SUM(CASE
             WHEN ob_type_cd_id = 6 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) bv_boyou_cafe,
       SUM(CASE
             WHEN ob_type_cd_id = 7 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) fu_fondue,
       SUM(CASE
             WHEN ob_type_cd_id = 8 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) ks_crab_shack,
       SUM(CASE
             WHEN ob_type_cd_id = 9 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) hp_hot_pot,
       SUM(CASE
             WHEN ob_type_cd_id = 10 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) ga_gastro_pub,
       SUM(CASE
             WHEN ob_type_cd_id = 11 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) s1_salty_dog,
       SUM(CASE
             WHEN ob_type_cd_id = 12 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) s3_curtis_stone,
       SUM(CASE
             WHEN ob_type_cd_id = 13 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) ph_photo,
       SUM(CASE
             WHEN ob_type_cd_id = 14 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) js_jewelry,
       SUM(CASE
             WHEN ob_type_cd_id = 15 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) gs_boutiques,
       SUM(CASE
             WHEN ob_type_cd_id = 16 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) bs_salon_spa,
       SUM(CASE
             WHEN ob_type_cd_id = 17 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) tb_chef_table,
       SUM(CASE
             WHEN ob_type_cd_id = 18 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) gv_streling_steakhouse,
       SUM(CASE
             WHEN ob_type_cd_id = 19 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) ha_harmony_cantonese,
       SUM(CASE
             WHEN ob_type_cd_id = 20 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) bq_planks_bbq,
       SUM(CASE
             WHEN ob_type_cd_id = 21 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) ea_steamers,
       SUM(CASE
             WHEN ob_type_cd_id = 22 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) wn_winemaker_dinner,
       SUM(CASE
             WHEN ob_type_cd_id = 23 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) la_french_bistro,
     SUM(CASE
             WHEN ob_type_cd_id = 25 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) sb_spa_spl_treat,
       SUM(CASE
             WHEN ob_type_cd_id = 26 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) ft_fitness,
       SUM(CASE
             WHEN ob_type_cd_id = 27 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) tw_teeth_whitening,
       SUM(CASE
             WHEN ob_type_cd_id = 28 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) be_body_services,
       SUM(CASE
             WHEN ob_type_cd_id = 29 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) bi_retail_services,
       SUM(CASE
             WHEN ob_type_cd_id = 30 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) bh_facial_services,
       SUM(CASE
             WHEN ob_type_cd_id = 31 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) ap_acupuncture,
       SUM(CASE
             WHEN ob_type_cd_id = 32 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) bo_medispa,
       SUM(CASE
             WHEN ob_type_cd_id = 33 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) th_thermal_pkg,
       SUM(CASE
             WHEN ob_type_cd_id = 34 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) s2_shop_shipping,
       SUM(CASE
             WHEN ob_type_cd_id = 35 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) t2_shop_tax,
       SUM(CASE
             WHEN ob_type_cd_id = 36 THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) lx_luxury_brand
  FROM obr_full_listing_final ofl
  GROUP BY campaign_id,campaign_name,voyage
 ORDER BY campaign_id,voyage

;
