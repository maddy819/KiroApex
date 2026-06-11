--------------------------------------------------------
--  DDL for Trigger SAMPLE_RESTAURANT_BIU
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."SAMPLE_RESTAURANT_BIU" 
    before insert or update
    on "SAMPLE_RESTAURANT"
    for each row
begin
    if inserting then
        :new.created := sysdate;  
        :new.created_by := coalesce(sys_context('APEX$SESSION','APP_USER'),user);
    end if;
    :new.updated := sysdate;
    :new.updated_by := coalesce(sys_context('APEX$SESSION','APP_USER'),user);
end SAMPLE_RESTAURANT_BIU;
/
ALTER TRIGGER "SBSAPEX"."SAMPLE_RESTAURANT_BIU" ENABLE;
