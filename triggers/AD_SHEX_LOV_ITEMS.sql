--------------------------------------------------------
--  DDL for Trigger AD_SHEX_LOV_ITEMS
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."AD_SHEX_LOV_ITEMS" 
  after delete on "SHEX_LOV_ITEMS"
  for each row

declare
  p_type varchar2(1);
  p_table_desc varchar2(100);

begin
   select nvl(comments,'LOV Details') into p_table_desc
    from all_tab_comments
   where table_name='SHEX_LOV_ITEMS';

   p_type:='D';

  shex_log_audit(p_type,'SHEX_LOV_ITEMS',p_table_desc,'LOV_ID',:OLD.LOV_ID,:NEW.LOV_ID,:OLD.LOV_ID);
  shex_log_audit(p_type,'SHEX_LOV_ITEMS',p_table_desc,'ITEM_ID',:OLD.ITEM_ID,:NEW.ITEM_ID,:OLD.LOV_ID);
  shex_log_audit(p_type,'SHEX_LOV_ITEMS',p_table_desc,'ITEM_DESC',:OLD.ITEM_DESC,:NEW.ITEM_DESC,:OLD.LOV_ID);
  shex_log_audit(p_type,'SHEX_LOV_ITEMS',p_table_desc,'ITEM_LONG_DESC',:OLD.ITEM_LONG_DESC,:NEW.ITEM_LONG_DESC,:OLD.LOV_ID);
  shex_log_audit(p_type,'SHEX_LOV_ITEMS',p_table_desc,'ENABLED_FLAG',:OLD.ENABLED_FLAG,:NEW.ENABLED_FLAG,:OLD.LOV_ID);
/*  shex_log_audit(p_type,'SHEX_LOV_ITEMS',p_table_desc,'CREATED_BY',:OLD.CREATED_BY,:NEW.CREATED_BY);
  shex_log_audit(p_type,'SHEX_LOV_ITEMS',p_table_desc,'CREATED_DATE',:OLD.CREATED_DATE,:NEW.CREATED_DATE);
  shex_log_audit(p_type,'SHEX_LOV_ITEMS',p_table_desc,'LAST_UPDATED_BY',:OLD.LAST_UPDATED_BY,:NEW.LAST_UPDATED_BY);
  shex_log_audit(p_type,'SHEX_LOV_ITEMS',p_table_desc,'LAST_UPDATED_DATE',:OLD.LAST_UPDATED_DATE,:NEW.LAST_UPDATED_DATE);
*/
end;


/
ALTER TRIGGER "SBSAPEX"."AD_SHEX_LOV_ITEMS" ENABLE;
