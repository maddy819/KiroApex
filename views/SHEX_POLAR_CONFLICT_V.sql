--------------------------------------------------------
--  DDL for View SHEX_POLAR_CONFLICT_V
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."SHEX_POLAR_CONFLICT_V" ("VOYAGE_NO", "CONFLICT", "COUNT") AS 
  with pax   as (select voyage, booking_no, cabin, first_name, last_name from shex_pax_list),
     payer as (select voyage, booking_no, cabin, first_name, last_name from shex_pax_list)
select tsh.voyage_no, nvl(ltrim(rtrim(polar_has_time_conflict(tsh.tour_dtl_pk, tsh.pax_booking_no))),'~') conflict, count(*) count
  from shex_tour_sales_hdr tsh,
       shex_tour_sales_dtl tsd,
       shex_tourmstr_hdr h,
       shex_tourmstr_dtl d,
       pax pl,
       payer ct
 where h.tour_hdr_pk=d.tour_hdr_pk
   and d.tour_dtl_pk = tsh.tour_dtl_pk
   and tsd.sales_pk(+) = tsh.sales_pk
   and tsd.trtype(+) = 'S'
   and pl.booking_no(+)=tsh.pax_booking_no
   and pl.voyage(+)=tsh.voyage_no
   and ct.booking_no(+)=tsh.charged_to
   and ct.voyage(+)=tsh.voyage_no
   and tsh.bkng_status='B'
   group by tsh.voyage_no, nvl(ltrim(rtrim(polar_has_time_conflict(tsh.tour_dtl_pk, tsh.pax_booking_no))),'~')
;
