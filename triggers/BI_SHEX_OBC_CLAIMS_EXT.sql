--------------------------------------------------------
--  DDL for Trigger BI_SHEX_OBC_CLAIMS_EXT
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BI_SHEX_OBC_CLAIMS_EXT" 
  before insert on  "SHEX_OBC_CLAIMS_EXT"
  for each row

begin
  if inserting then
    :NEW.Created_Date := sysdate;
    :NEW.Created_By := NVL(v('APP_USER'), USER);
  end if;
end;

/
ALTER TRIGGER "SBSAPEX"."BI_SHEX_OBC_CLAIMS_EXT" ENABLE;
