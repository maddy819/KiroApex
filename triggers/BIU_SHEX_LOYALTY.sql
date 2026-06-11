--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_LOYALTY
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_LOYALTY" 
  before insert or update on  "SHEX_LOYALTY"
  for each row
begin

  if inserting then
    :NEW.Created_Date := sysdate;
    :NEW.Created_By := NVL(v('APP_USER'), USER);

    if :NEW."LOYALTY_PK" is null then
      select "SHEX_LOYALTY_SEQ".nextval into :NEW."LOYALTY_PK" from dual;
    end if;
  end if;

  if updating then
    :NEW.Last_Updated_Date := sysdate;
    :NEW.Last_Updated_By := NVL(v('APP_USER'), USER);
  end if;

end;


/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_LOYALTY" ENABLE;
