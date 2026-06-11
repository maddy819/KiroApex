--------------------------------------------------------
--  DDL for Trigger BI_SHEX_AUDIT_LOG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BI_SHEX_AUDIT_LOG" 
  before insert on  "SHEX_AUDIT_LOG"
  for each row


begin

  if :NEW."LOG_ID" is null then
   select "SHEX_AUDIT_LOG_SEQ".nextval into :NEW."LOG_ID" from dual;
  end if;
end;


/
ALTER TRIGGER "SBSAPEX"."BI_SHEX_AUDIT_LOG" ENABLE;
