--------------------------------------------------------
--  DDL for Function CHECK_SB_APPLIED
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."CHECK_SB_APPLIED" (p_voyage varchar2)
return char
is
v_count number := 0;
begin
    select count(REASON_CATEGORY)into v_count
    from shex_tour_sales_hdr sh
        , shex_tour_sales_dtl sd
    where sd.TRTYPE = 'P'
    and sd.REASON_CATEGORY = 'Self Booking Promotion'
    and sd.SALES_PK = sh.SALES_PK
    and sh.VOYAGE_NO = p_voyage;
    if v_count = 0 then
      return 'N';
    else
     return 'Y';
    end if;
exception when others then    
    return 'N';
end check_sb_applied;

/
