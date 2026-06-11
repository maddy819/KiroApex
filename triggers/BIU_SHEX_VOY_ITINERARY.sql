--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_VOY_ITINERARY
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_VOY_ITINERARY" 
  before insert or update on  "SHEX_VOY_ITINERARY"
  for each row

begin
  if inserting or updating then
    :NEW.Last_refreshed_Date := sysdate;
  end if  ;
end;


/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_VOY_ITINERARY" ENABLE;
