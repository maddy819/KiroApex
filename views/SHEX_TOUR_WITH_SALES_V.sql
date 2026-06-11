--------------------------------------------------------
--  DDL for View SHEX_TOUR_WITH_SALES_V
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."SHEX_TOUR_WITH_SALES_V" ("SALES_PK", "TOUR_DTL_PK", "VOYAGE_NO", "TOUR_HDR_PK", "TOUR_SUBCODE", "TOUR_DATE", "DEPART_TIME", "RETURN_TIME", "DISCOVERY_TOUR", "CHILD_COST", "ADULT_COST", "CHARGED_TO", "PAX_BOOKING_NO", "BKNG_STATUS", "TICKET_TYPE", "PAX_TYPE", "PAYER_TYPE", "SALE_PRICE", "DISCOUNT", "REFUND_AMT", "CANCEL_AMT", "NET_PRICE", "PRINT_COUNT", "PRINT_FLAG", "LANGUAGE", "TRN_SOURCE", "TRANS_NUMBER", "TRANS_DATE", "GROUP_ID", "TRANSFERED_TO_SALES_PK", "CREATED_BY", "CREATED_DATE", "LAST_UPDATED_BY", "LAST_UPDATED_DATE", "PAX_STATUS", "PAX_BERTH_NO", "OFFICER_ACCNT", "PRICE_TYPE", "NO_SHOW_YN", "RRN", "DATE_BOOKED", "DATALOAD_STATUS", "ORIG_TOUR_DTL_PK", "SHIP_CODE", "BPG_AMT", "VD_AMT", "PROMO_DISCOUNT", "PROMO_TOUR_FLAG", "FOCUS_SALES_ORDER") AS 
  select s.sales_pk,
       s.tour_dtl_pk,
       t.voyage_no,
       t.tour_hdr_pk, --- rnp 7/1/2015
       t.tour_subcode,
       t.tour_date,
       t.depart_time,
       t.return_time,
       t.discovery_tour, --- rnp 7/1/2015
       t.child_cost,  --lc 02/16/2016
       t.adult_cost,  --lc 02/16/2016
       s.charged_to,
       s.pax_booking_no,
       s.bkng_status,
       s.ticket_type,
       s.pax_type,
       s.payer_type,
       s.sale_price,
       s.discount,
       s.refund_amt,
       s.cancel_amt, --- rnp 04/20/2015
       s.net_price,
       s.print_count,
       s.print_flag,
       s.language,
       s.trn_source,
       s.trans_number,
       s.trans_date,
       s.group_id,
       s.transfered_to_sales_pk,
       s.created_by,
       s.created_date,
       s.last_updated_by,
       s.last_updated_date,
       s.pax_status,
       s.pax_berth_no,
       s.officer_accnt,
       s.price_type,
       s.no_show_yn,
       s.rrn,
       s.date_booked,
       s.dataload_status,
       s.orig_tour_dtl_pk,
       s.ship_code,  --- rnp 02/09/2016
       s.bpg_amt,    --- rnp 02/23/2016
       s.vd_amt,     --- rnp 10/14/2016
			 t.promo_discount, t.promo_tour_flag, t.focus_sales_order --- rnp 2/11/2025
from shex_tour_sales_hdr s,
     shex_tourmstr_dtl t
where t.tour_dtl_pk=s.tour_dtl_pk

;
