--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_TOUR_LANGUAGE
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_TOUR_LANGUAGE" 
  before insert or update on  "SHEX_TOUR_LANGUAGE"
  for each row
begin

  if inserting then
    :NEW.Created_Date := sysdate;
    :NEW.Created_By := NVL(v('APP_USER'), USER);

    if :NEW."TOUR_LANGUAGE_PK" is null then
      select "SHEX_TOUR_LANGUAGE_SEQ".nextval into :NEW."TOUR_LANGUAGE_PK" from dual;
    end if;
  end if;

  if updating then
    :NEW.Last_Updated_Date := sysdate;
    :NEW.Last_Updated_By := NVL(v('APP_USER'), USER);
  end if;

end;


/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_TOUR_LANGUAGE" ENABLE;
