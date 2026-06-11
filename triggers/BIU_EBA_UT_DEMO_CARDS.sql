--------------------------------------------------------
--  DDL for Trigger BIU_EBA_UT_DEMO_CARDS
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_EBA_UT_DEMO_CARDS" 
   before insert or update on eba_ut_demo_cards
   for each row 
begin  
   if :new."ID" is null then
     select to_number(sys_guid(),'XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX') into :new.id from dual;
   end if;
end;
/
ALTER TRIGGER "SBSAPEX"."BIU_EBA_UT_DEMO_CARDS" ENABLE;
