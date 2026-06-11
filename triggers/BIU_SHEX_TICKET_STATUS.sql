--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_TICKET_STATUS
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_TICKET_STATUS" 
  before insert or update on  "SHEX_TICKET_STATUS"
  for each row

begin

  if inserting then
    :NEW.Created_Date := sysdate;
    :NEW.Created_By := NVL(v('APP_USER'), USER);

    if :NEW."STATUS_NUM" is null then
      select "SHEX_TICKET_STATUS_SEQ".nextval into :NEW."STATUS_NUM" from dual;
    end if;

  end if;

  if updating then
    :NEW.Last_Updated_Date := sysdate;
    :NEW.Last_Updated_By := NVL(v('APP_USER'), USER);
  end if;

end;


/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_TICKET_STATUS" ENABLE;
