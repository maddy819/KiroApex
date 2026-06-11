--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_PAX_LIST
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_PAX_LIST" 
  before insert or update on  "SHEX_PAX_LIST"
  for each row

DECLARE
  p_type varchar2(1);
  p_table_desc varchar2(100);

begin
  :NEW.last_refreshed_date := sysdate;

   select nvl(comments,'Passenger') into p_table_desc
    from all_tab_comments
   where table_name='SHEX_PAX_LIST';

  if inserting then
    p_type:='I';
  end if;

  if updating then
    p_type:='U';
  end if;

  shex_log_audit(p_type,'SHEX_PAX_LIST',p_table_desc,'TITLE',:OLD.TITLE||'-'||:OLD.BOOKING_NO,:NEW.TITLE||'-'||:NEW.BOOKING_NO,null);
  shex_log_audit(p_type,'SHEX_PAX_LIST',p_table_desc,'FIRST_NAME',:OLD.FIRST_NAME||'-'||:OLD.BOOKING_NO,:NEW.FIRST_NAME||'-'||:NEW.BOOKING_NO,null);
  shex_log_audit(p_type,'SHEX_PAX_LIST',p_table_desc,'LAST_NAME',:OLD.LAST_NAME||'-'||:OLD.BOOKING_NO,:NEW.LAST_NAME||'-'||:NEW.BOOKING_NO,null);
  shex_log_audit(p_type,'SHEX_PAX_LIST',p_table_desc,'BIRTH_DATE',to_char(:OLD.BIRTH_DATE,'MM/DD/YYYY')||'-'||:OLD.BOOKING_NO,to_char(:NEW.BIRTH_DATE,'MM/DD/YYYY')||'-'||:NEW.BOOKING_NO,null);
  shex_log_audit(p_type,'SHEX_PAX_LIST',p_table_desc,'CABIN',:OLD.CABIN||'-'||:OLD.BOOKING_NO,:NEW.CABIN||'-'||:NEW.BOOKING_NO,null);
  shex_log_audit(p_type,'SHEX_PAX_LIST',p_table_desc,'EMBARKDATE',to_char(:OLD.EMBARKDATE,'MM/DD/YYYY')||'-'||:OLD.BOOKING_NO,to_char(:NEW.EMBARKDATE,'MM/DD/YYYY'),null);
  shex_log_audit(p_type,'SHEX_PAX_LIST',p_table_desc,'DISEMBARKDATE',to_char(:OLD.DISEMBARKDATE,'MM/DD/YYYY')||'-'||:OLD.BOOKING_NO,to_char(:NEW.DISEMBARKDATE,'MM/DD/YYYY')||'-'||:NEW.BOOKING_NO,null);
  shex_log_audit(p_type,'SHEX_PAX_LIST',p_table_desc,'EMBARK_PORT_CODE',:OLD.EMBARK_PORT_CODE||'-'||:OLD.BOOKING_NO,:NEW.EMBARK_PORT_CODE||'-'||:NEW.BOOKING_NO,null);
  shex_log_audit(p_type,'SHEX_PAX_LIST',p_table_desc,'DEBARK_PORT_CODE',:OLD.DEBARK_PORT_CODE||'-'||:OLD.BOOKING_NO,:NEW.DEBARK_PORT_CODE||'-'||:NEW.BOOKING_NO,null);
  shex_log_audit(p_type,'SHEX_PAX_LIST',p_table_desc,'PAX_STATUS',:OLD.PAX_STATUS||'-'||:OLD.BOOKING_NO,:NEW.PAX_STATUS||'-'||:NEW.BOOKING_NO,null);
  shex_log_audit(p_type,'SHEX_PAX_LIST',p_table_desc,'GROUP_ID',:OLD.GROUP_ID||'-'||:OLD.BOOKING_NO,:NEW.GROUP_ID||'-'||:NEW.BOOKING_NO,null);
  shex_log_audit(p_type,'SHEX_PAX_LIST',p_table_desc,'PID',:OLD.PID||'-'||:OLD.BOOKING_NO,:NEW.PID||'-'||:NEW.BOOKING_NO,null);
  shex_log_audit(p_type,'SHEX_PAX_LIST',p_table_desc,'TWID',:OLD.TWID||'-'||:OLD.BOOKING_NO,:NEW.TWID||'-'||:NEW.BOOKING_NO,null);
  shex_log_audit(p_type,'SHEX_PAX_LIST',p_table_desc,'LOYALTYLEVEL',:OLD.LOYALTYLEVEL||'-'||:OLD.BOOKING_NO,:NEW.LOYALTYLEVEL||'-'||:NEW.BOOKING_NO,null);
  shex_log_audit(p_type,'SHEX_PAX_LIST',p_table_desc,'BERTH',:OLD.BERTH||'-'||:OLD.BOOKING_NO,:NEW.BERTH||'-'||:NEW.BOOKING_NO,null);
  shex_log_audit(p_type,'SHEX_PAX_LIST',p_table_desc,'LANGUAGE_CODE',:OLD.LANGUAGE_CODE||'-'||:OLD.BOOKING_NO,:NEW.LANGUAGE_CODE||'-'||:NEW.BOOKING_NO,null);
  shex_log_audit(p_type,'SHEX_PAX_LIST',p_table_desc,'SS_UPD_TIMESTAMP',:OLD.SS_UPD_TIMESTAMP,:NEW.SS_UPD_TIMESTAMP,null);
  shex_log_audit(p_type,'SHEX_PAX_LIST',p_table_desc,'BOOKING_NO',:OLD.BOOKING_NO,:NEW.BOOKING_NO,null);
  shex_log_audit(p_type,'SHEX_PAX_LIST',p_table_desc,'ORIGINAL_BOOKING_NUMBER',:OLD.ORIGINAL_BOOKING_NUMBER||'-'||:OLD.BOOKING_NO,:NEW.ORIGINAL_BOOKING_NUMBER||'-'||:NEW.BOOKING_NO,null);

end;

/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_PAX_LIST" ENABLE;
