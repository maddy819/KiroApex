--------------------------------------------------------
--  DDL for Trigger AXAM_USERS_TRIGGER
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."AXAM_USERS_TRIGGER" 
  before insert on "AXAM_USERS"
  for each row
begin
    if :NEW.AXAM_USER_NUM is null then
        select "AXAM_USERS_SEQ".nextval into :NEW.AXAM_USER_NUM from dual;
    end if;
end;
/
ALTER TRIGGER "SBSAPEX"."AXAM_USERS_TRIGGER" ENABLE;
