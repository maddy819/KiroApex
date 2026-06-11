--------------------------------------------------------
--  DDL for View OBR_FULL_LIST_FINAL_NEW_V
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."OBR_FULL_LIST_FINAL_NEW_V" ("CAMPAIGN_ID", "CAMPAIGN_NAME", "VOYAGE", "VOYAGE_DURATION", "END_DATE", "MAX_VAL_PER_GIFTS", "LESS_REDEEMED", "UNREDEEMED_AMT", "PRICE_DIFF", "SUB_TOTAL_1", "SUB_TOTAL_2", "SUB_TOTAL_3", "TOTAL_VARIANCE") AS 
  select v.campaign_id,
       v.campaign_name,
       v.voyage,
       v.voyage_duration,
       v.end_date,
       NVL((v.max_celeb_amt + v.max_nceleb_amt),0) max_val_per_gifts,
       NVL((v.redeemed_celeb_amt + v.redeemed_nceleb_amt),0) less_redeemed,
       v.unredeemed_amt,
       v.price_diff,
       NVL((v.max_celeb_amt + v.max_nceleb_amt), 0) sub_total_1,
       NVL((v.redeemed_celeb_amt + v.redeemed_nceleb_amt),0) sub_total_2,
       NVL((v.unredeemed_amt + v.price_diff),0) sub_total_3,
       NVL((v.max_celeb_amt + v.max_nceleb_amt),0) -
       NVL((v.redeemed_celeb_amt + v.redeemed_nceleb_amt),0) -
       NVL((v.unredeemed_amt + v.price_diff),0) total_variance
  from (SELECT campaign_id,
               campaign_name,
               voyage,
               cruise_end_date - cruise_start_date voyage_duration,
               cruise_end_date end_date,
               SUM(CASE
                     WHEN greetings <> 'Just Because' THEN
                      NVL(actual_offer_value, 0)
                     ELSE
                      0
                   END) max_celeb_amt, --maximum offer value for celebration
               SUM(CASE
                     WHEN greetings = 'Just Because' THEN
                      NVL(actual_offer_value, 0)
                     ELSE
                      0
                   END) max_nceleb_amt, --maximum offer value for non-celebration
               SUM(CASE
                     WHEN greetings <> 'Just Because' AND
                          gift_claim_status IS NOT NULL THEN
                      NVL(redeemed_amount, 0)
                     ELSE
                      0
                   END) redeemed_celeb_amt, --redeemed amount for celebration
               SUM(CASE
                     WHEN greetings = 'Just Because' AND
                          gift_claim_status IS NOT NULL THEN
                      NVL(redeemed_amount, 0)
                     ELSE
                      0
                   END) redeemed_nceleb_amt, --redeemed amount for non-celebration
               SUM(CASE
                     WHEN gift_claim_status IS NULL THEN
                      NVL(actual_offer_value, 0)
                     ELSE
                      0
                   END) unredeemed_amt, --unredeemed amount for celebration and non-celebration
               (select NVL(sum(actual_offer_value),0) - NVL(sum(redeemed_amount),0)
                  from obr_full_listing_final
                 where gift_claim_status = 'Redeemed'
                 and voyage = t.voyage) price_diff --price difference between maximum value and redeemed amount
          FROM obr_full_listing_final t
         GROUP BY campaign_id,
                  campaign_name,
                  brand_id,
                  ship_code,
                  voyage,
                  cruise_end_date,
                  cruise_start_date) v
 ORDER BY v.campaign_id, v.voyage


;
