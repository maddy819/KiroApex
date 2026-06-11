--------------------------------------------------------
--  DDL for Trigger AXAM_APPLICATIONS_TRIGGER
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."AXAM_APPLICATIONS_TRIGGER" 
  before insert on "AXAM_APPLICATIONS"
  for each row
begin
    if :new.AXAM_APPLICATION_NUM is null then
        select "AXAM_APPLICATIONS_SEQ".nextval into :NEW.AXAM_APPLICATION_NUM from dual;
    end if;    
end;
/
ALTER TRIGGER "SBSAPEX"."AXAM_APPLICATIONS_TRIGGER" ENABLE;
