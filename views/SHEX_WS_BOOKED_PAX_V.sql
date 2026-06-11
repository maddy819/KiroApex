--------------------------------------------------------
--  DDL for View SHEX_WS_BOOKED_PAX_V
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."SHEX_WS_BOOKED_PAX_V" ("VOYAGE_NO", "TOUR_SUBCODE", "TOUR_SHT_DESC", "PORT_CODE", "PORTNAME", "TOUR_TYPE", "ALL_DAY_YN", "WHEELCHAIR_YN", "ADULTS_ONLY_YN", "DISALLOW_CHILD_YN", "TOUR_STATUS", "TOUR_DATE", "DEPART_TIME", "RETURN_TIME", "PAX_TITLE", "PAX_FIRST_NAME", "PAX_LAST_NAME", "PARTICIPANT", "PAX_STATUS", "PAX_PAXTYPE", "AGE", "EMBARKDATE", "DISEMBARKDATE", "EMBARK_PORT_CODE", "DEBARK_PORT_CODE", "SECTION", "PAX_CABIN", "PAX_CABIN_CLASS", "GROUP_ID", "LOYALTYLEVEL", "PAX_BOOKING_NO", "TICKET_TYPE", "CHARGED_TO", "PROMO_DISCOUNT", "PROMO_TOUR_FLAG", "FOCUS_SALES_ORDER") AS 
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
       to_char(d.tour_date,'mm/dd/yyyy')tour_date,
       d.depart_time,
       d.return_time,
    --   to_char(d.depart_date,'mm/dd/yyyy')depart_date,
     --  to_char(d.return_date,'mm/dd/yyyy')return_date,
       pl.title pax_title,
       pl.first_name pax_first_name,
       pl.last_name pax_last_name,
       pl.first_name || ' ' || pl.last_name participant,
       pl.status pax_status,
       pl.pax_type pax_paxtype,
       pl.age,
       to_char(pl.embarkdate,'mm/dd/yyyy')embarkdate,
       to_char(pl.disembarkdate,'mm/dd/yyyy')disembarkdate,
       pl.embark_port_code,
       pl.debark_port_code,
       pl.section,
       pl.cabin pax_cabin,
       pl.cabin_class pax_cabin_class,
       pl.group_id,
       pl.loyaltylevel,
       tsh.pax_booking_no,
       tsh.ticket_type,
       tsh.charged_to,
			 d.promo_discount, d.promo_tour_flag, d.focus_sales_order --- rnp 2/11/2025
  from shex_tour_sales_hdr tsh,
       shex_tourmstr_hdr h,
       shex_tourmstr_dtl d,
       shex_all_pax_v pl
 where h.tour_hdr_pk=d.tour_hdr_pk
   and d.tour_dtl_pk = tsh.tour_dtl_pk
   and tsh.pax_booking_no=pl.booking_no(+)
   and (d.voyage_no=pl.voyage or pl.voyage is null)
   and tsh.bkng_status = 'B'

;
