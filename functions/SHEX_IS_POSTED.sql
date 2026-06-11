--------------------------------------------------------
--  DDL for Function SHEX_IS_POSTED
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."SHEX_IS_POSTED" (p_shipcode in VARCHAR2
                                         ,p_voyage in VARCHAR2
                                         ,p_booking_no in VARCHAR2
                                         ,p_trans_type in VARCHAR2
                                         ,p_locaname in VARCHAR2
                                         ,p_sales_dtl_pk in NUMBER)
   RETURN VARCHAR2 IS

  --- check if sales_dtl_pk is already posted in shipstar (guest_folio_trans)
  ncnt number;

BEGIN
    select count(*) into nCnt
      from guest_folio_trans@shipstar
     where ship_code=p_shipcode
       and voyage_no=p_voyage
       and   booking_no=p_booking_no
       and trans_type=p_trans_type
       and location_name=p_locaname
       and origin_trans_no=p_sales_dtl_pk;

   if nvl(nCnt,0) > 0 then
     return('Y');
   else
     return('N');
   end if;

 exception
    when others then
      shex_exception_handler_PKG.log_error('SHEX_IS_POSTED',
                                   ' Sales dtl pk already in Shipstar '||
                                   ' Sales dtl pk '||to_char(p_sales_dtl_pk),
                                   sqlcode,
                                   sqlerrm,
                                   'Sales dtl pk already in Shipstar.'||' SHEX_WS_PKG.SHEX_IS_POSTED. ','SENDEMAIL');

       return('Y');

END SHEX_IS_POSTED;

/
