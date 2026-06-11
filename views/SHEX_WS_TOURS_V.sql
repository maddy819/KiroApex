--------------------------------------------------------
--  DDL for View SHEX_WS_TOURS_V
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."SHEX_WS_TOURS_V" ("TOUR_DTL_PK", "SHIP_CODE", "VOYAGE_NO", "TOUR_HDR_PK", "PORT_CODE", "PORTNAME", "TOUR_SUBCODE", "TOUR_SHT_DESC", "ALL_DAY_FLAG", "ADULT_ONLY_FLAG", "WHEELCHAIR_FLAG", "DISCOVERY_TOUR", "CHILD_AGE_RESTRICTION", "PAYER_MIN_AGE", "TOUR_TYPE", "TOUR_DATE", "DEPART_TIME", "RETURN_TIME", "SALES_CURRENCY", "ADULT_PRICE", "CHILD_PRICE", "EMP_ADULT_PRICE", "EMP_CHILD_PRICE", "PROMO_FLAG", "MAX_REQUIRED", "CURRENT_BOOKED", "FRONT_DESK_RESERVED", "WAIT_TKT_COUNT", "CURRENT_AVAIL", "MOBILE_AVAIL", "TOUR_STATUS", "PROMO_DISCOUNT", "PROMO_TOUR_FLAG", "FOCUS_SALES_ORDER") AS 
  select d.tour_dtl_pk,
       d.ship_code,
       d.voyage_no,
       h.tour_hdr_pk,
       h.port_code,
       h.portname,
       d.tour_subcode,
       h.tour_sht_desc,
        -- nvl(h.all_day_yn, 'N') all_day_flag, --09142021 LC: due to P@S use this flag to display all_day instead of real time
       case when (depart_time = '0000AM' or return_time = '0000AM') then  'Y'
         else 'N'
       end all_day_flag,
       case when nvl(disallow_child_yn,'N')='Y' then 'Y' else 'N' end adult_only_flag,
    --    nvl(h.adults_only_yn, 'N') adult_only_flag,
       nvl(h.wheelchair_yn, 'N') wheelchair_flag,
       ---03/22/2016 LC
       nvl(discovery_tour,'No Discovery Tour') discovery_tour,
       --- rnp 7/28/2016 age restriction and min age must be converted into number because the value originates from shex_param.param_value which is defined as varchar2
       to_number(get_param('CHILD_AGE_RESTRICTION')) child_age_restriction,--03/22/2016 LC
       to_number(get_param('PAYER_MIN_AGE')) payer_min_age,   --03/22/2016 LC
       h.tour_type,
       d.tour_date,
       d.depart_time,
       d.return_time,
       d.sales_currency,
       d.curr_pax_adult_sp adult_price,
       d.curr_pax_child_sp child_price,
       d.emp_adult_sp emp_adult_price,
       d.emp_child_sp emp_child_price,
       nvl(d.PROMO_TOUR_FLAG, 'N') promo_flag,
       d.max_required,
       nvl(shex_util_pkg.get_tour_booked (d.tour_dtl_pk),0) current_booked,
       d.reserve_office_tkt front_desk_reserved,
       nvl(shex_util_pkg.get_tour_waitlist(d.tour_dtl_pk),0) wait_tkt_count,
       nvl(shex_util_pkg.get_tour_avail(d.tour_dtl_pk),0) current_avail,
       nvl(shex_util_pkg.get_mobile_tour_avail(d.tour_dtl_pk),0) mobile_avail,
       Case
         when d.self_bkng_ctrl  = 'Regular' Then
          case
            when nvl(shex_util_pkg.get_mobile_tour_avail(d.tour_dtl_pk),0) > 0 then
             'Book Now'
            when nvl(shex_util_pkg.get_mobile_tour_avail(d.tour_dtl_pk),0) <= 0 and nvl(shex_util_pkg.get_tour_avail(d.tour_dtl_pk),0)> 0 then
             'Available at Excursion Office Only'
            ELSE
             'Sold Out'
          END
         Else  -- If attribute1 is not Regular, display this message and don't allow to book
          d.self_bkng_ctrl
       END Tour_Status,
			 d.promo_discount, d.promo_tour_flag, d.focus_sales_order --- rnp 2/11/2025
  from shex_tourmstr_hdr h,
       shex_tourmstr_dtl d
   where d.tour_hdr_pk = h.tour_hdr_pk
   and d.tour_status ='A'
   and d.self_bkng_ctrl != '<Hide from Self-Booking>'
;
