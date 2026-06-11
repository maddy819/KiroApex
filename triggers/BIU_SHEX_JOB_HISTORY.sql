--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_JOB_HISTORY
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_JOB_HISTORY" 
  before insert or update on  "SHEX_JOB_HISTORY"
  for each row
DECLARE
BEGIN
  if inserting then
    :NEW.Created_Date := sysdate;
    :NEW.Created_By := NVL(v('APP_USER'), USER);

    if :NEW."JOB_HISTORY_PK" is null then
      select "SHEX_JOB_HISTORY_SEQ".nextval into :NEW."JOB_HISTORY_PK" from dual;
    end if;
  end if;

  if updating then
    :NEW.Last_Updated_Date := sysdate;
    :NEW.Last_Updated_By := NVL(v('APP_USER'), USER);
  end if;
END;


/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_JOB_HISTORY" ENABLE;
