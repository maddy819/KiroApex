--------------------------------------------------------
--  DDL for Trigger BIU_CTEM_PARAM
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_CTEM_PARAM" 
  before insert or update on  "CTEM_PARAM"
  for each row

declare
  p_type varchar2(1);
  p_table_desc varchar2(100);

begin
  select nvl(comments,'System Parameters') into p_table_desc
    from all_tab_comments
   where table_name='CTEM_PARAM';

  if inserting then
    :NEW.Created_Date := sysdate;
    :NEW.Created_By := NVL(v('APP_USER'), USER);

    if :NEW."PARAM_PK" is null then
      :NEW."PARAM_PK" := "CTEM_PARAM_SEQ".nextval;
    end if;
    p_type:='I';
  end if;

  if updating then
    :NEW.Updated_Date := sysdate;
    :NEW.Updated_By := NVL(v('APP_USER'), USER);
    p_type:='U';
  end if;
end;

/
ALTER TRIGGER "SBSAPEX"."BIU_CTEM_PARAM" ENABLE;
