--------------------------------------------------------
--  DDL for Trigger BI_SHEX_WS_LOG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BI_SHEX_WS_LOG" 
  before insert on SHEX_WS_LOG
  for each row
BEGIN
  :new.request_date := sysdate;
  :new.created_by := nvl(v('APP_USER'), user);

  if :new.id_ws_log is null then
    :new.id_ws_log := shex_ws_log_seq.nextval;
  end if;
END;


/
ALTER TRIGGER "SBSAPEX"."BI_SHEX_WS_LOG" ENABLE;
