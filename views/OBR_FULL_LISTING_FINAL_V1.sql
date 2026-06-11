--------------------------------------------------------
--  DDL for View OBR_FULL_LISTING_FINAL_V1
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."OBR_FULL_LISTING_FINAL_V1" ("CAMPAIGN_ID", "CAMPAIGN_NAME", "VOYAGE", "VOYAGE_DURATION", "END_DATE", "MAX_CELEB_AMT", "MAX_NCELEB_AMT", "REDEEMED_CELEB_AMT", "REDEEMED_NCELEB_AMT", "UNREDEEMED_AMT", "NOT_ELIGIBLE_CELEB_AMT", "NOT_ELIGIBLE_JB_AMT", "PRICE_DIFF", "SUB_TOTAL_1", "SUB_TOTAL_2", "SUB_TOTAL_3", "TOTAL_VARIANCE") AS 
  select v.campaign_id,
       v.campaign_name,
       v.voyage,
       v.voyage_duration,
       v.end_date,
       (v.max_celeb_amt - v.not_eligible_celeb_amt) max_celeb_amt,
       (v.max_nceleb_amt - v.not_eligible_jb_amt) max_nceleb_amt,
       v.redeemed_celeb_amt,
       v.redeemed_nceleb_amt,
       v.unredeemed_amt,
			 v.not_eligible_celeb_amt,
			 v.not_eligible_jb_amt,
       v.price_diff,
       ((v.max_celeb_amt - v.not_eligible_celeb_amt) + (v.max_nceleb_amt - v.not_eligible_jb_amt)) sub_total_1,
       v.redeemed_celeb_amt + v.redeemed_nceleb_amt sub_total_2,
       v.unredeemed_amt + v.price_diff sub_total_3,
       ((v.max_celeb_amt - v.not_eligible_celeb_amt) + (v.max_nceleb_amt - v.not_eligible_jb_amt)) -
       (v.redeemed_celeb_amt + v.redeemed_nceleb_amt) -
       (v.unredeemed_amt + v.price_diff) total_variance
  from (SELECT campaign_id,
               campaign_name,
               --obr_utils_pkg.GetShipName(brand_id, ship_code) ship_name, --this column is not required at ship site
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
                     WHEN UPPER(gift_claim_status) = 'UNREDEEMED' THEN
                      NVL(actual_offer_value, 0)
                     ELSE
                      0
                   END) unredeemed_amt, --unredeemed amount for celebration and non-celebration
								SUM(CASE
                     WHEN greetings <> 'Just Because' AND
											   UPPER(gift_claim_status) = 'NOT ELIGIBLE' THEN
                      NVL(actual_offer_value, 0)
                     ELSE
                      0
                   END) not_eligible_celeb_amt,	--Not Eligible amount for celebration
								SUM(CASE
                     WHEN greetings = 'Just Because' AND
                         UPPER(gift_claim_status) = 'NOT ELIGIBLE' THEN
                      NVL(actual_offer_value, 0)
                     ELSE
                      0
                   END) not_eligible_jb_amt, --Not Eligible amount for non-celebration
               (select sum(actual_offer_value) - sum(redeemed_amount)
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
