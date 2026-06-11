--------------------------------------------------------
--  DDL for Function GET_COUNT_OF_POSTED_DTL_LINE
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."GET_COUNT_OF_POSTED_DTL_LINE" (p_sales_pk in shex_tour_sales_hdr.sales_pk%type,
                                                        p_voyage in shex_voyage.voyage_no%type)
  RETURN VARCHAR2 AS

  /*******************************************************************************
    Description : Function to count the number of posted detail lines (shex_tour_sales_dtl)
                  Called from get_ticket_status_fnc.
                  Current and future voyage are being handled differently

    09/15/2014 Release 1.5.3 b 09152014 Initial release
    09/18/2014 Release 1.5.4 d 09182014 Added fnc description
    10/02/2014 Release 1.6.1 b 10022014 return null instead of X for future voy
    11/10/2014 Release 1.9     11102014 created a a new is_future_voyage function
  *******************************************************************************/

  l_post_status varchar2(1);


BEGIN
      --- return N if no posted detail lines, otherwise, return Y
  if is_future_voyage(p_voyage) then    --- before the voy becomes current (no attempt to post yet)
    return null; --- 10/1/2014 rnp

  else --for current and past voyages

    select decode (count(*), 0, 'N', 'Y') into l_post_status
      from shex_tour_sales_dtl
     where sales_pk=p_sales_pk
       and get_posting_flag(sales_dtl_pk) in ('S','V','N'); --- Sales, Void, No Need To Post

    return nvl(l_post_status,'Y');

  end if;

exception
  when others then
    return('N');
end;

/
