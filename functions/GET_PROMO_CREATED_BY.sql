--------------------------------------------------------
--  DDL for Function GET_PROMO_CREATED_BY
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."GET_PROMO_CREATED_BY" (p_voyage_no  in shex_tourmstr_v.voyage_no%type,
                                                p_pax_booking_no in shex_tour_sales_hdr.pax_booking_no%type,
                                                p_charged_booking_no in shex_tour_sales_hdr.pax_booking_no%type)
  return varchar2 AS
  cCreatedBy varchar2(20);

BEGIN
  with Tours as
 (select td.tour_dtl_pk, th.tour_type, td.tour_subcode
    from shex_tourmstr_hdr th, shex_tourmstr_dtl td
   where th.tour_hdr_pk = td.tour_hdr_pk and td.voyage_no = p_voyage_no)

select h.created_by
into cCreatedBy
from shex_tour_sales_hdr h
where h.pax_booking_no = p_pax_booking_no
and h.charged_to = p_charged_booking_no
and h.trn_source ='O'
and h.voyage_no = p_voyage_no
and h.tour_dtl_pk in (select t.tour_dtl_pk from tours t where t.tour_type in ('P'))
and rownum = 1;

  return cCreatedBy;
exception
  when no_data_found or too_many_rows then
    return(null);
END get_promo_created_by;

/
