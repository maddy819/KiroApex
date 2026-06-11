--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_DATALOAD_27
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_DATALOAD_27" 
  before insert or update on  "SHEX_DATALOAD_27"
  for each row
begin
  if inserting then
    if :NEW."DATALOAD_27_PK" is null then
      select "SHEX_DATALOAD_27_SEQ".nextval into :NEW."DATALOAD_27_PK" from dual;
    end if;
  end if;
end;

/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_DATALOAD_27" ENABLE;
