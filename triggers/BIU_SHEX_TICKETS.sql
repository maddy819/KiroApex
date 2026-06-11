--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_TICKETS
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_TICKETS" 
  before insert or update on  "SHEX_TICKETS"
  for each row

declare
  p_type varchar2(1);
  p_table_desc varchar2(100);
begin
  -- Remove trailing spaces and "special" characters (ex. tab, carriage return etc.)
  :NEW.DESC_1 := convert_char(trim(:NEW.DESC_1),'T');
  :NEW.DESC_2 := convert_char(trim(:NEW.DESC_2),'T');
  :NEW.DESC_3 := convert_char(trim(:NEW.DESC_3),'T');
  :NEW.DESC_4 := convert_char(trim(:NEW.DESC_4),'T');
  :NEW.DESC_5 := convert_char(trim(:NEW.DESC_5),'T');

  select nvl(comments,'Ticket Verbiage') into p_table_desc
    from all_tab_comments
   where table_name='SHEX_TICKETS';

  if inserting then
    :NEW.Created_Date := sysdate;
    :NEW.Created_By := NVL(v('APP_USER'), USER);

    if :NEW."VERBIAGE_ID" is null then
      select "SHEX_TICKETS_SEQ".nextval into :NEW."VERBIAGE_ID" from dual;
    end if;
    p_type:='I';
  end if;

  if updating then
    :NEW.Last_Updated_Date := sysdate;
    :NEW.Last_Updated_By := NVL(v('APP_USER'), USER);
    p_type:='U';
  end if;

  -- udpate status
  if length(rtrim(:new.desc_1)) >= 6 and length(rtrim(:new.desc_2)) >=6  then
    :new.ticket_status := 'C';
  else
    :new.ticket_status := 'I';
  end if;

  shex_log_audit(p_type,'SHEX_TICKETS',p_table_desc,'DESC_1',:OLD.DESC_1,:NEW.DESC_1,:OLD.VERBIAGE_ID);
  shex_log_audit(p_type,'SHEX_TICKETS',p_table_desc,'DESC_2',:OLD.DESC_2,:NEW.DESC_2,:OLD.VERBIAGE_ID);
  shex_log_audit(p_type,'SHEX_TICKETS',p_table_desc,'DESC_3',:OLD.DESC_3,:NEW.DESC_3,:OLD.VERBIAGE_ID);
  shex_log_audit(p_type,'SHEX_TICKETS',p_table_desc,'DESC_4',:OLD.DESC_4,:NEW.DESC_4,:OLD.VERBIAGE_ID);
  shex_log_audit(p_type,'SHEX_TICKETS',p_table_desc,'DESC_5',:OLD.DESC_5,:NEW.DESC_5,:OLD.VERBIAGE_ID);
  shex_log_audit(p_type,'SHEX_TICKETS',p_table_desc,'TICKET_STATUS',:OLD.TICKET_STATUS,:NEW.DESC_5,:OLD.VERBIAGE_ID);

end;

/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_TICKETS" ENABLE;
