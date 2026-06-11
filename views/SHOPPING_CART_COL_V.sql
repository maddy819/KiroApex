--------------------------------------------------------
--  DDL for View SHOPPING_CART_COL_V
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."SHOPPING_CART_COL_V" ("SEQ_ID", "TOUR_DTL_PK", "BOOKING_NO", "BKNG_STATUS", "TICKET_TYPE", "ALREADY_BOOKED_FLAG", "AGE_RESTRICTED_FLAG", "TIME_CONFLICT_FLAG", "TIME_CONFLICT_COLL_FLAG", "SALE_PRICE") AS 
  select seq_id,
       c001 as tour_dtl_pk,
       c002 as booking_no,
       c003 as bkng_status,
       c004 as ticket_type,
       c010 as already_booked_flag,
       c011 as age_restricted_flag,
       c012 as time_conflict_flag,
       c020 as time_conflict_coll_flag,
       n001 as sale_price
  from apex_collections
 where collection_name = 'SHOPPING_CART_COL'
;
