--------------------------------------------------------
--  DDL for Trigger AXAM_ROLES_TRIGGER
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."AXAM_ROLES_TRIGGER" 
  before insert on "AXAM_ROLES"
  for each row
begin
    if :NEW.AXAM_ROLE_NUM is null then
        select "AXAM_ROLES_SEQ".nextval into :NEW.AXAM_ROLE_NUM from dual;
    end if;    
end;
/
ALTER TRIGGER "SBSAPEX"."AXAM_ROLES_TRIGGER" ENABLE;
