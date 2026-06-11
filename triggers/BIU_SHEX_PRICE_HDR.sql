--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_PRICE_HDR
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_PRICE_HDR" 
  before insert or update on  "SHEX_PRICE_HDR"
  for each row

declare
  p_type varchar2(1);
  p_table_desc varchar2(100); 
  
begin

  select nvl(comments,'Price Header') into p_table_desc
    from all_tab_comments
   where table_name='SHEX_PRICE_HDR';

  if inserting then
    :NEW.Created_Date := sysdate;
    :NEW.Created_By := NVL(v('APP_USER'), USER);

    if :NEW."PRICING_HDR_PK" is null then
      select "SHEX_PRICE_HDR_SEQ".nextval into :NEW."PRICING_HDR_PK" from dual;
    end if;
    p_type:='I';
  end if;

  if updating then
    :NEW.Last_Updated_Date := sysdate;
    :NEW.Last_Updated_By := NVL(v('APP_USER'), USER);
    p_type:='U';
  end if;

  shex_log_audit(p_type,'SHEX_PRICE_HDR',p_table_desc,'PRICING_HDR_PK',:OLD.PRICING_HDR_PK,:NEW.PRICING_HDR_PK,:OLD.PRICING_HDR_PK);
  shex_log_audit(p_type,'SHEX_PRICE_HDR',p_table_desc,'PRICING_CODE',:OLD.PRICING_CODE,:NEW.PRICING_CODE,:OLD.PRICING_HDR_PK);
  shex_log_audit(p_type,'SHEX_PRICE_HDR',p_table_desc,'PRICING_NAME',:OLD.PRICING_NAME,:NEW.PRICING_NAME,:OLD.PRICING_HDR_PK);
  shex_log_audit(p_type,'SHEX_PRICE_HDR',p_table_desc,'VOYAGE_NO',:OLD.VOYAGE_NO,:NEW.VOYAGE_NO,:OLD.PRICING_HDR_PK);
  shex_log_audit(p_type,'SHEX_PRICE_HDR',p_table_desc,'EFF_DATE',:OLD.EFF_DATE,:NEW.EFF_DATE,:OLD.PRICING_HDR_PK);
  shex_log_audit(p_type,'SHEX_PRICE_HDR',p_table_desc,'EXPIRY_DATE',:OLD.EXPIRY_DATE,:NEW.EXPIRY_DATE,:OLD.PRICING_HDR_PK);
  shex_log_audit(p_type,'SHEX_PRICE_HDR',p_table_desc,'PER_BKNG_DISC',:OLD.PER_BKNG_DISC,:NEW.PER_BKNG_DISC,:OLD.PRICING_HDR_PK);
  shex_log_audit(p_type,'SHEX_PRICE_HDR',p_table_desc,'VOLUME_DISC',:OLD.VOLUME_DISC,:NEW.VOLUME_DISC,:OLD.PRICING_HDR_PK);
  shex_log_audit(p_type,'SHEX_PRICE_HDR',p_table_desc,'EXP_BY_VOY',:OLD.EXP_BY_VOY,:NEW.EXP_BY_VOY,:OLD.PRICING_HDR_PK);
  shex_log_audit(p_type,'SHEX_PRICE_HDR',p_table_desc,'PERCENT_DISC',:OLD.PERCENT_DISC,:NEW.PERCENT_DISC,:OLD.PRICING_HDR_PK);
  shex_log_audit(p_type,'SHEX_PRICE_HDR',p_table_desc,'DOLLAR_DISC',:OLD.DOLLAR_DISC,:NEW.DOLLAR_DISC,:OLD.PRICING_HDR_PK);
/*  shex_log_audit(p_type,'SHEX_PRICE_HDR',p_table_desc,'CREATED_BY',:OLD.CREATED_BY,:NEW.CREATED_BY);
  shex_log_audit(p_type,'SHEX_PRICE_HDR',p_table_desc,'CREATED_DATE',:OLD.CREATED_DATE,:NEW.CREATED_DATE);
  shex_log_audit(p_type,'SHEX_PRICE_HDR',p_table_desc,'LAST_UPDATED_BY',:OLD.LAST_UPDATED_BY,:NEW.LAST_UPDATED_BY);
  shex_log_audit(p_type,'SHEX_PRICE_HDR',p_table_desc,'LAST_UPDATED_DATE',:OLD.LAST_UPDATED_DATE,:NEW.LAST_UPDATED_DATE);
*/
end;


/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_PRICE_HDR" ENABLE;
