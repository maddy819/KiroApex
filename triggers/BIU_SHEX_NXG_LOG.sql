--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_NXG_LOG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_NXG_LOG" 
  before insert or update on  "SHEX_NXG_LOG"
  for each row
DECLARE
BEGIN
  if inserting then
    :NEW.Created_Date := sysdate;
    :NEW.Created_By := NVL(v('APP_USER'), USER);

    if :NEW.NXG_LOG_ID is null then
      select SHEX_NXG_LOG_SEQ.nextval into :NEW.NXG_LOG_ID from dual;
    end if;
  end if;

  if updating then
    :NEW.Last_Updated_Date := sysdate;
    :NEW.Last_Updated_By := NVL(v('APP_USER'), USER);
  end if;
END;


/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_NXG_LOG" ENABLE;
