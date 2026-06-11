--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_LOV_TYPE
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_LOV_TYPE" 
  before insert or update on  "SHEX_LOV_TYPE"
  for each row

declare
  p_type varchar2(1);
  p_table_desc varchar2(100);  
  
begin

  select nvl(comments,'LOV Header') into p_table_desc
    from all_tab_comments
   where table_name='SHEX_LOV_TYPE';
   
  if inserting then
    :NEW.Created_Date := sysdate;
    :NEW.Created_By := NVL(v('APP_USER'), USER);
    p_type:='I';

    if :NEW."LOV_ID" is null then
      select "SHEX_LOV_TYPE_SEQ".nextval into :NEW."LOV_ID" from dual;
    end if;
  end if;

  if updating then
    :NEW.Last_Updated_Date := sysdate;
    :NEW.Last_Updated_By := NVL(v('APP_USER'), USER);
    p_type:='U';
  end if;

  shex_log_audit(p_type,'SHEX_LOV_TYPE',p_table_desc,'LOV_ID',:OLD.LOV_ID,:NEW.LOV_ID,:OLD.LOV_ID);
  shex_log_audit(p_type,'SHEX_LOV_TYPE',p_table_desc,'LOV_NAME',:OLD.LOV_NAME,:NEW.LOV_NAME,:OLD.LOV_ID);
  shex_log_audit(p_type,'SHEX_LOV_TYPE',p_table_desc,'LOV_DESC',:OLD.LOV_DESC,:NEW.LOV_DESC,:OLD.LOV_ID);
  shex_log_audit(p_type,'SHEX_LOV_TYPE',p_table_desc,'LOV_CODE',:OLD.LOV_CODE,:NEW.LOV_CODE,:OLD.LOV_ID);
	shex_log_audit(p_type,'SHEX_LOV_TYPE',p_table_desc,'ENABLED_FLAG',:OLD.ENABLED_FLAG,:NEW.ENABLED_FLAG,:OLD.LOV_ID);
	shex_log_audit(p_type,'SHEX_LOV_TYPE',p_table_desc,'CREATED_BY',:OLD.CREATED_BY,:NEW.CREATED_BY,:OLD.LOV_ID);
	shex_log_audit(p_type,'SHEX_LOV_TYPE',p_table_desc,'CREATED_DATE',:OLD.CREATED_DATE,:NEW.CREATED_DATE,:OLD.LOV_ID);
	shex_log_audit(p_type,'SHEX_LOV_TYPE',p_table_desc,'LAST_UPDATED_BY',:OLD.LAST_UPDATED_BY,:NEW.LAST_UPDATED_BY,:OLD.LOV_ID);
	shex_log_audit(p_type,'SHEX_LOV_TYPE',p_table_desc,'LAST_UPDATED_DATE',:OLD.LAST_UPDATED_DATE,:NEW.LAST_UPDATED_DATE,:OLD.LOV_ID);

end;


/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_LOV_TYPE" ENABLE;
