--------------------------------------------------------
--  DDL for Trigger SHEX_PORT_MESSAGES_BIU
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."SHEX_PORT_MESSAGES_BIU" 
before insert or update on shex_port_messages
referencing new as new old as old
for each row
begin
    if inserting then
       :new.created_by := nvl(v('APP_USER'), USER);     
       :new.created_on := localtimestamp;
    end if;

    :new.updated_by := nvl(v('APP_USER'), USER);
    :new.updated_on := localtimestamp;
end;
/
ALTER TRIGGER "SBSAPEX"."SHEX_PORT_MESSAGES_BIU" ENABLE;
