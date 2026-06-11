--------------------------------------------------------
--  DDL for Trigger BI_SHEX_TOUR_SALE_HOLDS
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BI_SHEX_TOUR_SALE_HOLDS" 
before insert on shex_tour_sale_holds
for each row
begin
  :new.sale_hold_pk := shex_tour_sale_holds_seq.nextval;
  :new.hold_timestamp := systimestamp;
  :new.apex_session_id := v('APP_SESSION');
end;

/
ALTER TRIGGER "SBSAPEX"."BI_SHEX_TOUR_SALE_HOLDS" ENABLE;
