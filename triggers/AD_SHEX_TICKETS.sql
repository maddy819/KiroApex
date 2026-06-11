--------------------------------------------------------
--  DDL for Trigger AD_SHEX_TICKETS
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."AD_SHEX_TICKETS" 
  after delete on  "SHEX_TICKETS"
  for each row

declare
  p_type varchar2(1);
  p_table_desc varchar2(100);  

begin
  select nvl(comments,'Ticket Verbiage') into p_table_desc
    from all_tab_comments
   where table_name='SHEX_TICKETS';
  p_type:='D';

  shex_log_audit(p_type,'SHEX_TICKETS',p_table_desc,'DESC_1',:OLD.DESC_1,:NEW.DESC_1,:OLD.VERBIAGE_ID);
  shex_log_audit(p_type,'SHEX_TICKETS',p_table_desc,'DESC_2',:OLD.DESC_2,:NEW.DESC_2,:OLD.VERBIAGE_ID);
  shex_log_audit(p_type,'SHEX_TICKETS',p_table_desc,'DESC_3',:OLD.DESC_3,:NEW.DESC_3,:OLD.VERBIAGE_ID);
  shex_log_audit(p_type,'SHEX_TICKETS',p_table_desc,'DESC_4',:OLD.DESC_4,:NEW.DESC_4,:OLD.VERBIAGE_ID);
  shex_log_audit(p_type,'SHEX_TICKETS',p_table_desc,'DESC_5',:OLD.DESC_5,:NEW.DESC_5,:OLD.VERBIAGE_ID);
  shex_log_audit(p_type,'SHEX_TICKETS',p_table_desc,'TICKET_STATUS',:OLD.TICKET_STATUS,:NEW.DESC_5,:OLD.VERBIAGE_ID);

end;


/
ALTER TRIGGER "SBSAPEX"."AD_SHEX_TICKETS" ENABLE;
