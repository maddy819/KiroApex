--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_CAMPAIGN_HDR
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_CAMPAIGN_HDR" 
  before insert or update on  "SHEX_CAMPAIGN_HDR"
  for each row
begin

  if inserting then
    :NEW.Created_Date := sysdate;
    :NEW.Created_By := NVL(v('APP_USER'), USER);

    if :NEW."CAMPAIGN_PK" is null then
      select "SHEX_CAMPAIGN_SEQ".nextval into :NEW."CAMPAIGN_PK" from dual;
    end if;
  end if;

  if updating then
    :NEW.Last_Updated_Date := sysdate;
    :NEW.Last_Updated_By := NVL(v('APP_USER'), USER);
  end if;

end;


/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_CAMPAIGN_HDR" ENABLE;
