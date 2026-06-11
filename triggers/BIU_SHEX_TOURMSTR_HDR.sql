--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_TOURMSTR_HDR
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_TOURMSTR_HDR" 
  before insert or update on  "SHEX_TOURMSTR_HDR"
  for each row

declare
  p_type varchar2(1);
  p_table_desc varchar2(100);  

begin

  select nvl(comments,'Tour Master Header') into p_table_desc
    from all_tab_comments
   where table_name='SHEX_TOURMSTR_HDR';

  if inserting then
    :NEW.Created_Date := sysdate;
    :NEW.Created_By := NVL(v('APP_USER'), USER);

    if :NEW."TOUR_HDR_PK" is null then
      select "SHEX_TOURMSTR_HDR_SEQ".nextval into :NEW."TOUR_HDR_PK" from dual;
    end if;
    p_type:='I';
  end if;

  if updating then
    :NEW.Last_Updated_Date := sysdate;
    :NEW.Last_Updated_By := NVL(v('APP_USER'), USER);
    p_type:='U';
  end if;

/*  --shex_log_audit(p_type,'SHEX_TOURMSTR_HDR',p_table_desc,'TOUR_HDR_PK',:OLD.TOUR_HDR_PK,:NEW.TOUR_HDR_PK,:OLD.TOUR_HDR_PK);
  --shex_log_audit(p_type,'SHEX_TOURMSTR_HDR',p_table_desc,'TOUR_CODE',:OLD.TOUR_CODE,:NEW.TOUR_CODE,:OLD.TOUR_HDR_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_HDR',p_table_desc,'TOUR_SHT_DESC',:OLD.TOUR_SHT_DESC,:NEW.TOUR_SHT_DESC,:OLD.TOUR_HDR_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_HDR',p_table_desc,'TOUR_LONG_DESC',:OLD.TOUR_LONG_DESC,:NEW.TOUR_LONG_DESC,:OLD.TOUR_HDR_PK);
  --shex_log_audit(p_type,'SHEX_TOURMSTR_HDR',p_table_desc,'TOUR_TYPE_PK',:OLD.TOUR_TYPE_PK,:NEW.TOUR_TYPE_PK,:OLD.TOUR_HDR_PK);
  --shex_log_audit(p_type,'SHEX_TOURMSTR_HDR',p_table_desc,'TOUR_FEEDBACK',:OLD.TOUR_FEEDBACK,:NEW.TOUR_FEEDBACK,:OLD.TOUR_HDR_PK);
  --shex_log_audit(p_type,'SHEX_TOURMSTR_HDR',p_table_desc,'TOUR_TRADE_ID',:OLD.TOUR_TRADE_ID,:NEW.TOUR_TRADE_ID,:OLD.TOUR_HDR_PK);
  --shex_log_audit(p_type,'SHEX_TOURMSTR_HDR',p_table_desc,'OPEN_DATE',:OLD.OPEN_DATE,:NEW.OPEN_DATE,:OLD.TOUR_HDR_PK);
  --shex_log_audit(p_type,'SHEX_TOURMSTR_HDR',p_table_desc,'CLOSE_DATE',:OLD.CLOSE_DATE,:NEW.CLOSE_DATE,:OLD.TOUR_HDR_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_HDR',p_table_desc,'PORT_CODE',:OLD.PORT_CODE,:NEW.PORT_CODE,:OLD.TOUR_HDR_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_HDR',p_table_desc,'PORTSUFFIX',:OLD.PORTSUFFIX,:NEW.PORTSUFFIX,:OLD.TOUR_HDR_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_HDR',p_table_desc,'PORTNAME',:OLD.PORTNAME,:NEW.PORTNAME,:OLD.TOUR_HDR_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_HDR',p_table_desc,'ALL_DAY_YN',:OLD.ALL_DAY_YN,:NEW.ALL_DAY_YN,:OLD.TOUR_HDR_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_HDR',p_table_desc,'WHEELCHAIR_YN',:OLD.WHEELCHAIR_YN,:NEW.WHEELCHAIR_YN,:OLD.TOUR_HDR_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_HDR',p_table_desc,'ADULTS_ONLY_YN',:OLD.ADULTS_ONLY_YN,:NEW.ADULTS_ONLY_YN,:OLD.TOUR_HDR_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_HDR',p_table_desc,'DISALLOW_CHILD_YN',:OLD.DISALLOW_CHILD_YN,:NEW.DISALLOW_CHILD_YN,:OLD.TOUR_HDR_PK);
  --shex_log_audit(p_type,'SHEX_TOURMSTR_HDR',p_table_desc,'CREATED_BY',:OLD.CREATED_BY,:NEW.CREATED_BY);
  --shex_log_audit(p_type,'SHEX_TOURMSTR_HDR',p_table_desc,'CREATED_DATE',:OLD.CREATED_DATE,:NEW.CREATED_DATE);
  --shex_log_audit(p_type,'SHEX_TOURMSTR_HDR',p_table_desc,'LAST_UPDATED_BY',:OLD.LAST_UPDATED_BY,:NEW.LAST_UPDATED_BY);
  --shex_log_audit(p_type,'SHEX_TOURMSTR_HDR',p_table_desc,'LAST_UPDATED_DATE',:OLD.LAST_UPDATED_DATE,:NEW.LAST_UPDATED_DATE);
  shex_log_audit(p_type,'SHEX_TOURMSTR_HDR',p_table_desc,'TOUR_TYPE',:OLD.TOUR_TYPE,:NEW.TOUR_TYPE,:OLD.TOUR_HDR_PK);*/


end;
/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_TOURMSTR_HDR" ENABLE;
