--------------------------------------------------------
--  DDL for Function GET_CURRENT_VOYAGE
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."GET_CURRENT_VOYAGE" RETURN shex_pax_list.voyage%type AS
    l_current_voyage shex_pax_list.voyage%type;
  BEGIN
    select voyage_no
      into l_current_voyage
      from shex_voyage where current_voyage='true';

    return l_current_voyage;
    exception when no_data_found then
       return(null);
  END get_current_voyage;

/
