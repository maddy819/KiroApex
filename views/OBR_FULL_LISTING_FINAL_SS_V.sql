--------------------------------------------------------
--  DDL for View OBR_FULL_LISTING_FINAL_SS_V
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."OBR_FULL_LISTING_FINAL_SS_V" ("CAMPAIGN_ID", "CAMPAIGN_NAME", "VOYAGE", "VOYAGE_DURATION", "END_DATE", "BOUTIQUES_AMT", "DINING_FOR_ONE_AMT", "DINING_FOR_TWO_AMT", "SPA_AMT", "PHOTO_AMT", "SHOREX_AMT", "CASINO_AMT", "ART_AMT", "SUB_TOTAL", "POSTED_UNDER_P5", "TOTAL_REDEEMED_AMT") AS 
  SELECT campaign_id,
       campaign_name,
       voyage,
       cruise_end_date - cruise_start_date voyage_duration,
       cruise_end_date end_date,
       SUM(CASE
             WHEN gift = 'Boutiques' THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) boutiques_amt,--total amount for Boutiques gift
       SUM(CASE
             WHEN gift = 'Dining for One' THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) Dining_for_One_amt,--total amount for Dining for one gift
       SUM(CASE
             WHEN gift = 'Dining for Two' THEN
              nvl(redeemed_amount, 0)
             ELSE
              0
           END) Dining_for_Two_amt,--total amount for Dining for two gift
       SUM(CASE
             WHEN gift = 'Spa' THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) spa_amt,--total amount for Spa gift
       SUM(CASE
             WHEN gift = 'Photo' THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) photo_amt,--total amount for Photo gift
       SUM(CASE
             WHEN gift = 'Shorex' THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) Shorex_amt,--total amount for Shorex gift
       SUM(CASE
             WHEN gift = 'Casino' THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) Casino_amt,--total amount for Casino gift
       SUM(CASE
             WHEN gift = 'Art' THEN
              NVL(redeemed_amount, 0)
             ELSE
              0
           END) Art_amt,--total amount for art gift
        SUM(CASE
              WHEN gift != 'Spa' THEN
               NVL(redeemed_amount, 0)
              ELSE
                0
            END) Sub_total,
        SUM(CASE
              WHEN POST_RESP_CODE = 0 THEN
                NVL(redeemed_amount, 0)
              ELSE
                0
            END) POSTED_UNDER_P5,
       NVL((SELECT SUM(redeemed_celeb_amt + redeemed_nceleb_amt)
          FROM obr_full_listing_final_v fv
         WHERE fv.campaign_id = ft.campaign_id
           AND fv.voyage = ft.voyage), 0) Total_redeemed_amt
  FROM obr_full_listing_final ft
 GROUP BY campaign_id,
          campaign_name,
          brand_id,
          ship_code,
          voyage,
          cruise_end_date,
          cruise_start_date
 ORDER BY campaign_id, brand_id, ship_code, voyage


;
