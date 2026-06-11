--------------------------------------------------------
--  DDL for Function GET_PAX_NAME
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."GET_PAX_NAME" (p_voyage_no in shex_tourmstr_v.voyage_no%type, p_booking_no in shex_tour_sales_hdr.pax_booking_no%type)
  return varchar2 AS
    cName varchar2(100);

  BEGIN
    select v.title||' '||v.first_name||' '||v.last_name into cName
      from shex_all_pax_v v
     where v.booking_no = p_booking_no
       and v.voyage = p_voyage_no;
    return cName;
    exception when no_data_found or too_many_rows then
      return(null);
  END get_pax_name;

/
