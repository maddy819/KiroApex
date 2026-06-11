--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_VOYAGE
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_VOYAGE" 
  before insert or update on  "SHEX_VOYAGE"
  for each row

declare
  p_type varchar2(1);
  p_table_desc varchar2(100);

begin

  select nvl(comments,'Voyage') into p_table_desc
    from all_tab_comments
   where table_name='SHEX_VOYAGE';

--  if inserting or updating then -- 12/29/2014 jl ?
  if inserting then
    p_type:='I';
  elsif updating then
    p_type:='U';
  end if  ;

  :NEW.Last_refreshed_Date := sysdate;

  shex_log_audit(p_type,'SHEX_VOYAGE',p_table_desc,'VOYAGE_NO',:OLD.VOYAGE_NO,:NEW.VOYAGE_NO,null);
  shex_log_audit(p_type,'SHEX_VOYAGE',p_table_desc,'SHIP_CODE',:OLD.SHIP_CODE,:NEW.SHIP_CODE,null);
  shex_log_audit(p_type,'SHEX_VOYAGE',p_table_desc,'EMBARK_DATE',:OLD.EMBARK_DATE,:NEW.EMBARK_DATE,null);
  shex_log_audit(p_type,'SHEX_VOYAGE',p_table_desc,'DISEMBARK_DATE',:OLD.DISEMBARK_DATE,:NEW.DISEMBARK_DATE,null);
  shex_log_audit(p_type,'SHEX_VOYAGE',p_table_desc,'CURRENT_VOYAGE',:OLD.CURRENT_VOYAGE,:NEW.CURRENT_VOYAGE,null);

end;

/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_VOYAGE" ENABLE;
