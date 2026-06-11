--------------------------------------------------------
--  DDL for Function GET_TOUR_TYPE
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."GET_TOUR_TYPE" (p_tour_hdr_pk shex_tourmstr_hdr.tour_hdr_pk%type)
 RETURN shex_tourmstr_hdr.tour_type%type AS
    l_tour_type shex_tourmstr_hdr.tour_type%type;
  BEGIN
    select tour_type
      into l_tour_type
      from shex_tourmstr_hdr h
       where h.tour_hdr_pk = p_tour_hdr_pk;

    return l_tour_type;
    exception when no_data_found then
       return(null);
  END get_tour_type;

/
