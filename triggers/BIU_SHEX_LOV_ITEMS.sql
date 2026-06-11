--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_LOV_ITEMS
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_LOV_ITEMS" 
  before insert or update on  "SHEX_LOV_ITEMS"
  for each row


begin

  if inserting then
    :NEW.Created_Date := sysdate;
    :NEW.Created_By := NVL(v('APP_USER'), USER);

    if :NEW."ITEM_ID" is null then
      select "SHEX_LOV_ITEMS_SEQ".nextval into :NEW."ITEM_ID" from dual;
    end if;
  end if;

  if updating then
    :NEW.Last_Updated_Date := sysdate;
    :NEW.Last_Updated_By := NVL(v('APP_USER'), USER);
  end if;

end;

/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_LOV_ITEMS" ENABLE;
