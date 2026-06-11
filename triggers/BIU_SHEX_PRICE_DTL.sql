--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_PRICE_DTL
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_PRICE_DTL" 
  before insert or update on  "SHEX_PRICE_DTL"
  for each row

declare
  p_type varchar2(1);
  p_table_desc varchar2(100);  

begin

  select nvl(comments,'Pricing Details') into p_table_desc
    from all_tab_comments
   where table_name='SHEX_PRICE_DTL';
   
  if inserting then
    :NEW.Created_Date := sysdate;
    :NEW.Created_By := NVL(v('APP_USER'), USER);

    if :NEW."PRICING_DTL_PK" is null then
      select "SHEX_PRICE_DTL_SEQ".nextval into :NEW."PRICING_DTL_PK" from dual;
    end if;
    p_type:='I';
  end if;

  if updating then
    :NEW.Last_Updated_Date := sysdate;
    :NEW.Last_Updated_By := NVL(v('APP_USER'), USER);
    p_type:='U';
  end if;

  shex_log_audit(p_type,'SHEX_PRICE_DTL',p_table_desc,'PRICING_DTL_PK',:OLD.PRICING_DTL_PK,:NEW.PRICING_DTL_PK,:OLD.PRICING_DTL_PK);
  shex_log_audit(p_type,'SHEX_PRICE_DTL',p_table_desc,'PRICING_HDR_PK',:OLD.PRICING_HDR_PK,:NEW.PRICING_HDR_PK,:OLD.PRICING_DTL_PK);
  shex_log_audit(p_type,'SHEX_PRICE_DTL',p_table_desc,'RESTRICTION',:OLD.RESTRICTION,:NEW.RESTRICTION,:OLD.PRICING_DTL_PK);
  shex_log_audit(p_type,'SHEX_PRICE_DTL',p_table_desc,'TYPE_CODE_ID',:OLD.TYPE_CODE_ID,:NEW.TYPE_CODE_ID,:OLD.PRICING_DTL_PK);
  shex_log_audit(p_type,'SHEX_PRICE_DTL',p_table_desc,'TYPE_ITEM',:OLD.TYPE_ITEM,:NEW.TYPE_ITEM,:OLD.PRICING_DTL_PK);
/*  shex_log_audit(p_type,'SHEX_PRICE_DTL',p_table_desc,'CREATED_BY',:OLD.CREATED_BY,:NEW.CREATED_BY);
  shex_log_audit(p_type,'SHEX_PRICE_DTL',p_table_desc,'CREATED_DATE',:OLD.CREATED_DATE,:NEW.CREATED_DATE);
  shex_log_audit(p_type,'SHEX_PRICE_DTL',p_table_desc,'LAST_UPDATED_BY',:OLD.LAST_UPDATED_BY,:NEW.LAST_UPDATED_BY);
  shex_log_audit(p_type,'SHEX_PRICE_DTL',p_table_desc,'LAST_UPDATED_DATE',:OLD.LAST_UPDATED_DATE,:NEW.LAST_UPDATED_DATE);
*/
end;


/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_PRICE_DTL" ENABLE;
