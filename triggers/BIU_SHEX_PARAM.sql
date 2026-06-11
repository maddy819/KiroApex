--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_PARAM
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_PARAM" 
  before insert or update on  "SHEX_PARAM"
  for each row

declare
  p_type varchar2(1);
  p_table_desc varchar2(100);

begin
  select nvl(comments,'System Parameters') into p_table_desc
    from all_tab_comments
   where table_name='SHEX_PARAM';

  if inserting then
    :NEW.Created_Date := sysdate;
    :NEW.Created_By := NVL(v('APP_USER'), USER);

    if :NEW."PARAM_PK" is null then
      :NEW."PARAM_PK" := "SHEX_PARAM_SEQ".nextval;
    end if;
    p_type:='I';
  end if;

  if updating then
    :NEW.Last_Updated_Date := sysdate;
    :NEW.Last_Updated_By := NVL(v('APP_USER'), USER);
    p_type:='U';
  end if;

  /*** 04/06/2015 rnp
        removed audit log for updates on other shex_param columns
        only need to track changes on param_name and param_value
        added the last parameter - can pass any distinctive column value of the row being added/updated.
  ***/
  shex_log_audit(p_type,'SHEX_PARAM',p_table_desc,'PARAM_NAME',:OLD.PARAM_NAME,:NEW.PARAM_NAME,:OLD.PARAM_PK,:OLD.PARAM_NAME);
  shex_log_audit(p_type,'SHEX_PARAM',p_table_desc,'PARAM_VALUE',:OLD.PARAM_VALUE,:NEW.PARAM_VALUE,:OLD.PARAM_PK,:OLD.PARAM_NAME);

end;

/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_PARAM" ENABLE;
