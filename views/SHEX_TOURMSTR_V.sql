--------------------------------------------------------
--  DDL for View SHEX_TOURMSTR_V
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."SHEX_TOURMSTR_V" ("TOUR_HDR_PK", "TOUR_CODE", "TOUR_SHT_DESC", "TOUR_LONG_DESC", "TOUR_TYPE_PK", "TOUR_FEEDBACK", "TOUR_TRADE_ID", "OPEN_DATE", "CLOSE_DATE", "PORT_CODE", "PORTSUFFIX", "PORTNAME", "ALL_DAY_YN", "WHEELCHAIR_YN", "ADULTS_ONLY_YN", "DISALLOW_CHILD_YN", "TOUR_TYPE", "TOUR_DTL_PK", "TOUR_SUBCODE", "VENDOR_PK", "SHIP_CODE", "VOYAGE_NO", "TOUR_DATE", "CAP_REQ_FLAG", "PREPAID_YN", "GENERIC_YN", "DEPART_TIME", "RETURN_TIME", "DEPART_DATE", "RETURN_DATE", "DAYS_IN_PORT", "NO_OF_DAYS", "DAY_OF_EXCURSION", "NEXT_TOUR_BUFFER", "IS_TAXABLE_YN", "TAX_TRANS_TYPE", "TAX_RATE", "SALES_CURRENCY", "COST_CURRENCY", "INIT_FOREX", "PRICE_FOREX", "ORIG_PAX_ADULT_SP", "ORIG_PAX_CHILD_SP", "CURR_PAX_ADULT_SP", "CURR_PAX_CHILD_SP", "MANUAL_PRICE_UPDATE", "EMP_ADULT_SP", "EMP_CHILD_SP", "ADULT_COST", "CHILD_COST", "MAX_REQUIRED", "TOUR_LIMIT", "ALARM", "MIN_REQUIRED", "WAITLIST_LIMIT", "NO_ESCORTS_ALLOWED", "ADULT_BREAKAGE", "CHILD_BREAKAGE", "ACTUAL_ADULT_ATTD", "ACTUAL_CHILD_ATTD", "ACTUAL_ESCORT_ATTD", "EMPLOYEE_DISC_RATE", "TOUR_STATUS", "DATALOAD_STATUS", "DISCOVERY_TOUR", "RESERVE_OFFICE_TKT", "SELF_BKNG_CTRL", "PROMO_TOUR_FLAG", "PROMO_DISCOUNT", "FOCUS_SALES_ORDER") AS 
  select h.tour_hdr_pk,
       h.tour_code,
       h.tour_sht_desc,
       h.tour_long_desc,
       h.tour_type_pk,
       h.tour_feedback,
       h.tour_trade_id,
       h.open_date,
       h.close_date,
       h.port_code,
       h.portsuffix,
       h.portname,
       h.all_day_yn,
       h.wheelchair_yn,
       h.adults_only_yn,
       h.disallow_child_yn,
       h.tour_type,
       --h.created_by,
       --h.created_date,
       --h.last_updated_by,
       --h.last_updated_date,
       d.tour_dtl_pk,
       --d.tour_hdr_pk,
       d.tour_subcode,
       d.vendor_pk,
       d.ship_code,
       d.voyage_no,
       d.tour_date,
       d.cap_req_flag,
       d.prepaid_yn,
       d.generic_yn,
       d.depart_time,
       d.return_time,
       d.depart_date,
       d.return_date,
       d.days_in_port,
       d.no_of_days,
       d.day_of_excursion,
       d.next_tour_buffer,
       d.is_taxable_yn,
       d.tax_trans_type,
       d.tax_rate,
       d.sales_currency,
       d.cost_currency,
       d.init_forex,
       d.price_forex,
       d.orig_pax_adult_sp,
       d.orig_pax_child_sp,
       d.curr_pax_adult_sp,
       d.curr_pax_child_sp,
       d.manual_price_update,
			 case when get_param('EMPLOYEE_DISCOUNT')='YES' then d.emp_adult_sp else d.curr_pax_adult_sp end emp_adult_sp,  --- rnp 2/11/2025
       case when get_param('EMPLOYEE_DISCOUNT')='YES' then d.emp_child_sp else d.curr_pax_child_sp end emp_child_sp,  --- rnp 2/11/2025
       d.adult_cost,
       d.child_cost,
       d.max_required,
       d.tour_limit,
       d.alarm,
       d.min_required,
       d.waitlist_limit,
       d.no_escorts_allowed,
       d.adult_breakage,
       d.child_breakage,
       d.actual_adult_attd,
       d.actual_child_attd,
       d.actual_escort_attd,
       d.employee_disc_rate,
       d.tour_status,
       d.dataload_status,
       --- rnp 7/1/2015
       d.discovery_tour,
       --- rnp 2/25/2016
       d.reserve_office_tkt,
       --- self booking control rnp 2/25/2016
       d.self_bkng_ctrl,
       --- focus sales flag rnp 3/1/2016
       d.promo_tour_flag,  d.promo_discount, d.focus_sales_order --- rnp 2/11/2025
--d.created_by,
--d.created_date,
--d.last_updated_by,
--d.last_updated_date
  from shex_tourmstr_hdr h, shex_tourmstr_dtl d
 where h.tour_hdr_pk = d.tour_hdr_pk(+)
 and d.tour_status = 'A'
--  and d.tour_date >= add_months(sysdate, -12)

;
