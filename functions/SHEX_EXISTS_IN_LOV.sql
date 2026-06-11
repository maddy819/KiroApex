--------------------------------------------------------
--  DDL for Function SHEX_EXISTS_IN_LOV
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."SHEX_EXISTS_IN_LOV" (pLovCode in NUMBER, pLovItemDesc in VARCHAR2)
   RETURN VARCHAR2 IS


/*******************************************************************************
    Description : Check if value exists in the specified lov code
    03/17/2016 rnp
  *******************************************************************************/

  ncnt number;

BEGIN
   select count(*) into nCnt
     from shex_lov_v v
    where v.lov_code=pLovCode
      and v.ITEM_DESC=pLovItemDesc
      and v.item_enabled_flag='Y';

   if nvl(nCnt,0) = 0 then
     return('N');
   else
     return('Y');
   end if;

 exception
    when others then
     return('N');

END SHEX_EXISTS_IN_LOV;

/
