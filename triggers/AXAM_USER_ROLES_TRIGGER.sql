--------------------------------------------------------
--  DDL for Trigger AXAM_USER_ROLES_TRIGGER
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."AXAM_USER_ROLES_TRIGGER" 
  before insert on "AXAM_USER_ROLES"
  for each row
begin
    if :NEW.AXAM_USER_ROLE_NUM is null then
        select "AXAM_USER_ROLES_SEQ".nextval into :NEW.AXAM_USER_ROLE_NUM from dual;
    end if;
end;
/
ALTER TRIGGER "SBSAPEX"."AXAM_USER_ROLES_TRIGGER" ENABLE;
