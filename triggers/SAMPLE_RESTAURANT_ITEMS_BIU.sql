--------------------------------------------------------
--  DDL for Trigger SAMPLE_RESTAURANT_ITEMS_BIU
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."SAMPLE_RESTAURANT_ITEMS_BIU" 
    before insert or update
    on "SAMPLE_RESTAURANT_ITEMS"
    for each row
begin
    if inserting then
        :new.CREATED := sysdate;
        :new.CREATED_BY := coalesce(sys_context('APEX$SESSION','APP_USER'),user);
    end if;
    :new.UPDATED := sysdate;
    :new.UPDATED_BY := coalesce(sys_context('APEX$SESSION','APP_USER'),user);
end "SAMPLE_RESTAURANT_ITEMS_BIU";
/
ALTER TRIGGER "SBSAPEX"."SAMPLE_RESTAURANT_ITEMS_BIU" ENABLE;
