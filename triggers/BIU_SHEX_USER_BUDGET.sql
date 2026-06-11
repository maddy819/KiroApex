--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_USER_BUDGET
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_USER_BUDGET" 
  before insert or update  on shex_user_budget  
  for each row

  -- local variables here
begin
  if inserting then
    :NEW.Created_Date := sysdate;
    :NEW.Created_By   := NVL(v('APP_USER'), USER);
  
  end if;

  if :NEW.BUDGET_AMOUNT != :OLD.BUDGET_AMOUNT
    then
--  if updating then
    :NEW.Last_Updated_Date := sysdate;
    :NEW.Last_Updated_By   := NVL(v('APP_USER'), USER);
  end if;
end BIU_SHEX_USER_BUDGET;


/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_USER_BUDGET" ENABLE;
