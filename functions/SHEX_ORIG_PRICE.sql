--------------------------------------------------------
--  DDL for Function SHEX_ORIG_PRICE
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."SHEX_ORIG_PRICE" (pTourSubCode in VARCHAR, pPaxType in VARCHAR2)
   RETURN NUMBER IS

  /*******************************************************************************
    Description : Function to return original price based on the following criteria
                   - get the maximun orig price from all tours existing in the shex_tourmstr_dtl table
                   - rounded off to whole number
                  Called from Regular and Transfer/Shuttle Maintenance page
    12/10/2013 Release 1 Initial release
               Release 1.x Get maximum price by Tour subcode (7 char code - RSD100A) not by Tour header (6 char code - RSD100)
    09/18/2014 Release 1.5.4 d 09182014 Added fnc description and exception handling
  *******************************************************************************/


BEGIN

  DECLARE
     nPrice number;

  BEGIN
    if pPaxType='A' then
     select max(orig_pax_adult_sp)
       into nPrice
       from shex_tourmstr_dtl
      where tour_subcode = pTourSubCode;
---      where substr(tour_subcode,1,6)=substr(pTourSubCode,1,6);
    elsif pPaxType='C' then
     select max(orig_pax_child_sp)
       into nPrice
       from shex_tourmstr_dtl
      where tour_subcode = pTourSubCode;
---      where substr(tour_subcode,1,6)=substr(pTourSubCode,1,6);
    end if;

    return(nPrice);

 exception
    when no_data_found then
      nPrice:=0;
      return(nPrice);
    when others then --- rnp 09/18/2014
     shex_exception_handler_PKG.log_error('SHEX_ORIG_PRICE_FNC',
                                       'shex_orig_price'||
                                       pTourSubCode||' '||pPaxType,
                                       sqlcode,
                                       sqlerrm,
      'Error unknown error in shex_orig_price fnc ...','SENDEMAIL');
      nPrice:=0;
      return(nPrice);
  END;

END SHEX_ORIG_PRICE;

/
