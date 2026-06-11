--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_OFC_LIST
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_OFC_LIST" 
  before insert or update on  "SHEX_OFC_LIST"
  for each row

begin
  if inserting or updating then
    :NEW.Last_refreshed_Date := sysdate;
  end if  ;
end;

/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_OFC_LIST" ENABLE;
