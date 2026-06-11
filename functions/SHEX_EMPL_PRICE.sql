--------------------------------------------------------
--  DDL for Function SHEX_EMPL_PRICE
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."SHEX_EMPL_PRICE" (pVoyage in VARCHAR2, pTourSubCode in VARCHAR2, pDiscRate in NUMBER, pPaxType in VARCHAR2, pOrigPrice in NUMBER)
   RETURN NUMBER IS

  /*******************************************************************************
    Description : Function to return discounted price for employee based on the following criteria
                   - get the lowest orig price or current price (whichever is lower) from all tours existing in the shex_tourmstr_dtl table
                   - rounded off to whole number
                  Called from shex_dataload_pkg
    12/10/2013 Release 1 Initial release
               Release 1.x Get minimum price by Tour subcode (7 char code - RSD100A) not by Tour header (6 char code - RSD100)
    07/19/2014 Release 1.3 07302014 Added current price
    09/18/2014 Release 1.5.4 d 09182014 Added fnc description and exception handling
    11/21/2014 Release 2.0.3 11212014 New parameter added - voyage
                                      Changed the rules in computing Employee price (adult and child)
                                      use Original price less 20%, if the result is less than the cost, use the cost
  *******************************************************************************/

BEGIN

  DECLARE
     nPrice number; nCost number; nCurrPrice number;

  BEGIN

   if pPaxType='A' then --- Adult ticket

     if  nvl(pDiscRate,0) <> 0 then
       nPrice:= round(nvl(pOrigPrice,0) - (nvl(pOrigPrice,0)*(pDiscRate/100)));
     end if;
     /*  11/21/2014 rnp replaced with new rules
     select case when nvl(pDiscRate,0) <> 0 then
              round(nvl(min(least(orig_pax_adult_sp,nvl(pCurrPrice,curr_pax_adult_sp))),0)-
                    nvl((min(least(orig_pax_adult_sp,nvl(pCurrPrice,curr_pax_adult_sp)))*(pDiscRate/100)),0),0)
            else
              0.00
            end orig_pax_adult
       into nPrice
       from shex_tourmstr_dtl d
      where voyage_no=pVoyage
        and tour_subcode=pTourSubCode;
      ---substr(tour_subcode,1,6)=substr(pTourSubCode,1,6);
    */
   end if;

   return(nPrice);

   if pPaxType='C' then --- Child ticket

     if  nvl(pDiscRate,0) <> 0 then
       nPrice:= round(nvl(pOrigPrice,0) - (nvl(pOrigPrice,0)*(pDiscRate/100)));
     end if;

/*   11/21/2014 rnp replaced with new rules
     select case when nvl(pDiscRate,0) <> 0 then
              round( nvl(min(least(orig_pax_child_sp,nvl(pCurrPrice,curr_pax_child_sp))),0)-
                     nvl((min(least(orig_pax_child_sp,nvl(pCurrPrice,curr_pax_child_sp)))*(pDiscRate/100)),0),0)
            else
              0.00
            end orig_pax_child
       into nPrice
       from shex_tourmstr_dtl
      where voyage_no=pVoyage
        and tour_subcode=pTourSubCode;
      --substr(tour_subcode,1,6)=substr(pTourSubCode,1,6);
*/
   end if;

   return(nPrice);

 exception
    when no_data_found then
      nPrice:=nvl(pOrigPrice,0);
      return(nPrice);
    when others then --- rnp 09/18/2014
     shex_exception_handler_PKG.log_error('SHEX_EMPL_PRICE_FNC',
                                       'shex_empl_price'||
                                       pTourSubCode||' '||to_char(pDiscRate,'999.99')||' '||pPaxType||' '||to_char(pOrigPrice,'999,990.00'),
                                       sqlcode,
                                       sqlerrm,
      'Error in shex_empl_price fnc. Cannot determine the price. Used the orig price instead ...','NOSENDEMAIL');
      nPrice:=nvl(pOrigPrice,0);
      return(nPrice);
  END;

END SHEX_EMPL_PRICE;

/
