--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_TOUR_SALES_NXT_DTL
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_TOUR_SALES_NXT_DTL" 
  before insert or update on  "SHEX_TOUR_SALES_NXT_DTL"
  for each row

declare
begin
  if inserting then
    :NEW.Created_Date := sysdate;
    :NEW.Created_By := NVL(v('APP_USER'), USER);

    if :NEW."SALES_DTL_PK" is null then
      select "SHEX_TOUR_SALES_NXT_DTL_SEQ".nextval into :NEW."SALES_DTL_PK" from dual;
    end if;
  end if;

  if updating then
    :NEW.Last_Updated_Date := sysdate;
    :NEW.Last_Updated_By := NVL(v('APP_USER'), USER);
  end if;
end;

/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_TOUR_SALES_NXT_DTL" ENABLE;
