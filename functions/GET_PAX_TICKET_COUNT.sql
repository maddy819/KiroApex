--------------------------------------------------------
--  DDL for Function GET_PAX_TICKET_COUNT
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."GET_PAX_TICKET_COUNT" (p_voyage_no  in shex_tourmstr_v.voyage_no%type,
                                                p_booking_no in shex_tour_sales_hdr.pax_booking_no%type)
  return number AS
  cCount number;

BEGIN

  select count(*) num_tkt
    into cCount
    from shex_tour_sales_hdr h, shex_tour_sales_dtl d
   where voyage_no = p_voyage_no
     and h.sales_pk = d.sales_pk
    /* and pax_booking_no in (select booking_no
                              from shex_pax_list
                             where voyage = p_voyage_no)
                               and cabin is null)*/
     and pax_booking_no = p_booking_no
     and h.bkng_status != 'C'
     and d.trtype ='S'
   group by h.pax_booking_no;

  return cCount;

exception
  when no_data_found or too_many_rows then
    return(null);
END get_pax_ticket_count;

/
