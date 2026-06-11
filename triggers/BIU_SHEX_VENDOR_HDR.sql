--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_VENDOR_HDR
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_VENDOR_HDR" 
  before insert or update on  "SHEX_VENDOR_HDR"
  for each row
begin

  if inserting then
    :NEW.Created_Date := sysdate;
    :NEW.Created_By := NVL(v('APP_USER'), USER);

    if :NEW."VENDOR_PK" is null then
      select "SHEX_VENDOR_HDR_SEQ".nextval into :NEW."VENDOR_PK" from dual;
    end if;
  end if;

  if updating then
    :NEW.Last_Updated_Date := sysdate;
    :NEW.Last_Updated_By := NVL(v('APP_USER'), USER);
  end if;

  --- 2021/07/28 rnp
  if instr(:NEW.email_address,';') > 0 then
     :NEW.email_address:= replace(:NEW.email_address,';',',');
  end if;

  if instr(:NEW.xplore_email_address,';') > 0 then
     :NEW.xplore_email_address:= replace(:NEW.xplore_email_address,';',',');
  end if;

end;


/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_VENDOR_HDR" ENABLE;
