--------------------------------------------------------
--  DDL for Trigger BI_SHEX_MENU
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BI_SHEX_MENU" 
  before insert on  "SHEX_MENU"
  for each row
begin

  if inserting then

    if :NEW."MENU_ID" is null then
      select "SHEX_MENU_SEQ".nextval into :NEW."MENU_ID" from dual;
    end if;

  end if;

end;


/
ALTER TRIGGER "SBSAPEX"."BI_SHEX_MENU" ENABLE;
