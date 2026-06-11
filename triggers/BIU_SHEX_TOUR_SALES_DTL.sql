--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_TOUR_SALES_DTL
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_TOUR_SALES_DTL" 
  before insert or update on  "SHEX_TOUR_SALES_DTL"
  for each row

declare
  p_type varchar2(1);
  p_table_desc varchar2(100);

begin

  select nvl(comments,'Tour Sales Details') into p_table_desc
    from all_tab_comments
   where table_name='SHEX_TOUR_SALES_DTL';

  if inserting then
    :NEW.Created_Date := sysdate;
   if :NEW.Created_by is null then --- rnp 8/16/2016 only if shex_sales_pkg.add_tour_sale is not passing any value for created_by
    --- rnp 7/17/2015 separate xplore users from pax booking
    if xplore_user(NVL(v('APP_USER'), USER)) = 'Y' then
     :NEW.Created_By := NVL(v('APP_USER'), USER);
    else
     :NEW.Created_By := 'SELF'; --- ipad
    end if;
   end if;
    if :NEW."SALES_DTL_PK" is null then
      select "SHEX_TOUR_SALES_DTL_SEQ".nextval into :NEW."SALES_DTL_PK" from dual;
    end if;
    p_type:='I';
  end if;

  if updating then
    :NEW.Last_Updated_Date := sysdate;
    --- rnp 7/17/2015 separate xplore users from pax booking
    if xplore_user(NVL(v('APP_USER'), USER)) = 'Y' then
     :NEW.Last_Updated_By := NVL(v('APP_USER'), USER);
    else
     :NEW.Last_Updated_By := 'SELF'; --- self booking
    end if;
    p_type:='U';
  end if;

  --shex_log_audit(p_type,'SHEX_TOUR_SALES_DTL',p_table_desc,'SALES_DTL_PK',:OLD.SALES_DTL_PK,:NEW.SALES_DTL_PK,:OLD.SALES_DTL_PK);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_DTL',p_table_desc,'SALES_PK',:OLD.SALES_PK,:NEW.SALES_PK,:OLD.SALES_DTL_PK);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_DTL',p_table_desc,'TRTYPE',:OLD.TRTYPE,:NEW.TRTYPE,:OLD.SALES_DTL_PK);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_DTL',p_table_desc,'REASON',:OLD.REASON,:NEW.REASON,:OLD.SALES_DTL_PK);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_DTL',p_table_desc,'PROCESSED_BY',:OLD.PROCESSED_BY,:NEW.PROCESSED_BY,:OLD.SALES_DTL_PK);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_DTL',p_table_desc,'PROCESSED_DATE',:OLD.PROCESSED_DATE,:NEW.PROCESSED_DATE,:OLD.SALES_DTL_PK);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_DTL',p_table_desc,'ADJ_AMOUNT',:OLD.ADJ_AMOUNT,:NEW.ADJ_AMOUNT,:OLD.SALES_DTL_PK);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_DTL',p_table_desc,'ADJ_PERCENT',:OLD.ADJ_PERCENT,:NEW.ADJ_PERCENT,:OLD.SALES_DTL_PK);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_DTL',p_table_desc,'AMOUNT',:OLD.AMOUNT,:NEW.AMOUNT,:OLD.SALES_DTL_PK);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_DTL',p_table_desc,'POSTED_BY',:OLD.POSTED_BY,:NEW.POSTED_BY,:OLD.SALES_DTL_PK);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_DTL',p_table_desc,'POSTED_DATE',:OLD.POSTED_DATE,:NEW.POSTED_DATE,:OLD.SALES_DTL_PK);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_DTL',p_table_desc,'CREATED_BY',:OLD.CREATED_BY,:NEW.CREATED_BY);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_DTL',p_table_desc,'CREATED_DATE',:OLD.CREATED_DATE,:NEW.CREATED_DATE);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_DTL',p_table_desc,'LAST_UPDATED_BY',:OLD.LAST_UPDATED_BY,:NEW.LAST_UPDATED_BY);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_DTL',p_table_desc,'LAST_UPDATED_DATE',:OLD.LAST_UPDATED_DATE,:NEW.LAST_UPDATED_DATE);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_DTL',p_table_desc,'PRICING_HDR_PK',:OLD.PRICING_HDR_PK,:NEW.PRICING_HDR_PK,:OLD.SALES_DTL_PK);
 /* shex_log_audit(p_type,'SHEX_TOUR_SALES_DTL',p_table_desc,'POST_RESP_MSG',:OLD.POST_RESP_MSG,:NEW.POST_RESP_MSG,:OLD.SALES_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_DTL',p_table_desc,'POST_RESP_CODE',:OLD.POST_RESP_CODE,:NEW.POST_RESP_CODE,:OLD.SALES_DTL_PK);*/

end;
/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_TOUR_SALES_DTL" ENABLE;
