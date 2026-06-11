--------------------------------------------------------
--  DDL for View SHEX_SALES_HDR_PRINT_V
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."SHEX_SALES_HDR_PRINT_V" ("VOYAGE_NO", "TOUR_SUBCODE", "TOUR_SHT_DESC", "PORT_CODE", "PORTNAME", "TOUR_TYPE", "ALL_DAY_YN", "WHEELCHAIR_YN", "ADULTS_ONLY_YN", "DISALLOW_CHILD_YN", "TOUR_STATUS", "TOUR_DATE", "DEPART_TIME", "RETURN_TIME", "DEPART_DATE", "RETURN_DATE", "COST_CURRENCY", "SALES_CURRENCY", "VENDOR_PK", "ORIG_PAX_ADULT_SP", "ORIG_PAX_CHILD_SP", "CURR_PAX_ADULT_SP", "CURR_PAX_CHILD_SP", "EMP_ADULT_SP", "EMP_CHILD_SP", "ADULT_COST", "CHILD_COST", "MAX_REQUIRED", "MIN_REQUIRED", "WAITLIST_LIMIT", "NO_ESCORTS_ALLOWED", "EMPLOYEE_DISC_RATE", "PREPAID_YN", "TOUR_DLOAD_STATUS", "PAX_TITLE", "PAX_FIRST_NAME", "PAX_LAST_NAME", "PARTICIPANT", "PAX_STATUS", "PAX_PAXTYPE", "BIRTH_DATE", "AGE", "EMBARKDATE", "DISEMBARKDATE", "EMBARK_PORT_CODE", "DEBARK_PORT_CODE", "SECTION", "PAX_CABIN", "PAX_CABIN_CLASS", "GROUP_ID", "LOYALTYLEVEL", "PAYER_TITLE", "PAYER_FIRST_NAME", "PAYER_LAST_NAME", "PAYER", "PAYER_CABIN", "PAYER_STATUS", "PAYER_PAXTYPE", "PAX_BOOKING_NO", "SALE_PRICE", "DISCOUNT", "REFUND_AMT", "CANCEL_AMT", "NET_PRICE", "TRANSFERED_TO_SALES_PK", "TRANS_NUMBER", "TRANS_DATE", "BKNG_STATUS", "TICKET_TYPE", "PRINT_COUNT", "PRINT_FLAG", "SALES_PK", "TOUR_DTL_PK", "CHARGED_TO", "TRN_SOURCE", "SALES_DLOAD_STATUS", "DESC_1", "DESC_2", "DESC_3", "DESC_4", "DESC_5", "TICKET_STATUS", "LANGUAGE_CODE", "PAX_LANGUAGE_CODE", "PROMO_TOUR_FLAG", "PROMO_DISCOUNT", "FOCUS_SALES_ORDER") AS 
  select d.voyage_no,
       d.tour_subcode,
       h.tour_sht_desc,
       h.port_code,
       h.portname,
       h.tour_type,
       h.all_day_yn,
       h.wheelchair_yn,
       h.adults_only_yn,
       h.disallow_child_yn,
       d.tour_status,
       d.tour_date,
       d.depart_time,
       d.return_time,
       d.depart_date,
       d.return_date,
       d.cost_currency,
       d.sales_currency,
       d.vendor_pk,
       d.orig_pax_adult_sp,
       d.orig_pax_child_sp,
       d.curr_pax_adult_sp,
       d.curr_pax_child_sp,
       d.emp_adult_sp,
       d.emp_child_sp,
       d.adult_cost,
       d.child_cost,
       d.max_required,
       d.min_required,
       d.waitlist_limit,
       d.no_escorts_allowed,
       d.employee_disc_rate,
       d.prepaid_yn,
       d.dataload_status tour_dload_status,
       pl.title pax_title,
       pl.first_name pax_first_name,
       pl.last_name pax_last_name,
       pl.first_name || ' ' || pl.last_name participant,
       pl.status pax_status,
       pl.pax_type pax_paxtype,
       pl.birth_date,
       pl.age,
       pl.embarkdate,
       pl.disembarkdate,
       pl.embark_port_code,
       pl.debark_port_code,
       pl.section,
       pl.cabin pax_cabin,
       pl.cabin_class pax_cabin_class,
       pl.group_id,
       pl.loyaltylevel,
       ct.title payer_title,
       ct.first_name payer_first_name,
       ct.last_name payer_last_name,
       ct.first_name || ' ' || ct.last_name payer,
       ct.cabin payer_cabin,
       ct.status payer_status,
       ct.pax_type payer_paxtype,
       tsh.pax_booking_no,
       tsh.sale_price,
       tsh.discount,
       tsh.refund_amt,
       tsh.cancel_amt, --- rnp 04/20/2015
       tsh.net_price,
       tsh.transfered_to_sales_pk,
       tsh.trans_number,
       tsh.trans_date,
       tsh.bkng_status,
       tsh.ticket_type,
       tsh.print_count,
       tsh.print_flag,
       tsh.sales_pk,
       d.tour_dtl_pk,
       tsh.charged_to,
       tsh.trn_source,
       tsh.dataload_status sales_dload_status,
       tk.desc_1, tk.desc_2,tk.desc_3, tk.desc_4, tk.desc_5, tk.ticket_status,
       tk.language_code, pl.language_code pax_language_code,
			 d.promo_tour_flag, d.promo_discount, d.focus_sales_order --- rnp 2/11/2025
  from shex_tour_sales_hdr tsh,
       shex_tourmstr_hdr h,
       shex_tourmstr_dtl d,
       shex_tickets tk,
       shex_all_pax_v pl,
       shex_all_pax_v ct
 where h.tour_hdr_pk=d.tour_hdr_pk
   and d.tour_dtl_pk = tsh.tour_dtl_pk
   and d.tour_subcode=tk.tour_subcode(+)
   and d.voyage_no=tk.voyage(+)
   --and tk.language_code(+)='ENG'
   and tsh.pax_booking_no=pl.booking_no(+)
   and tsh.charged_to=ct.booking_no(+)
   and (d.voyage_no=pl.voyage or pl.voyage is null)
   and (d.voyage_no=ct.voyage or ct.voyage is null)
   --and tk.verbiage_id = shex_print_pkg.get_verbiage_id(pl.language_code, d.voyage_no, d.tour_subcode)
   and tk.language_code=shex_print_pkg.get_language_cd(pl.language_code, d.voyage_no, d.tour_subcode)

;
