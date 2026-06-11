--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_DATALOAD_81
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_DATALOAD_81" 
  before insert or update on  "SHEX_DATALOAD_81"
  for each row
begin
  if inserting then
    if :NEW."DATALOAD_81_PK" is null then
      select "SHEX_DATALOAD_81_SEQ".nextval into :NEW."DATALOAD_81_PK" from dual;
    end if;
  end if;
end;

/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_DATALOAD_81" ENABLE;
