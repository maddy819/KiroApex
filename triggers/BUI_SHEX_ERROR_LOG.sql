--------------------------------------------------------
--  DDL for Trigger BUI_SHEX_ERROR_LOG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BUI_SHEX_ERROR_LOG" 
  before insert or update on  shex_error_log
  for each row
DECLARE
BEGIN
  if inserting then
    :NEW.Created_Date := sysdate;
    :NEW.Created_By := NVL(v('APP_USER'), USER);

    if :NEW.ERROR_PK is null then
      select shex_error_log_seq.nextval into :NEW.ERROR_PK from dual;
    end if;
  end if;

END;


/
ALTER TRIGGER "SBSAPEX"."BUI_SHEX_ERROR_LOG" ENABLE;
