--------------------------------------------------------
--  DDL for Trigger AD_SHEX_TOUR_SALES_HDR
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."AD_SHEX_TOUR_SALES_HDR" 
  after delete on  "SHEX_TOUR_SALES_HDR"
  for each row

declare
  p_type varchar2(1);
  p_table_desc varchar2(100);

begin

  select nvl(comments,'Tour Sales Header') into p_table_desc
    from all_tab_comments
   where table_name='SHEX_TOUR_SALES_HDR';

  p_type:='D';

  --shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'SALES_PK',:OLD.SALES_PK,:NEW.SALES_PK,:OLD.SALES_PK);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'TOUR_DTL_PK',:OLD.TOUR_DTL_PK,:NEW.TOUR_DTL_PK,:OLD.SALES_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'PAX_BOOKING_NO',:OLD.PAX_BOOKING_NO,:NEW.PAX_BOOKING_NO,:OLD.SALES_PK);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'PAX_BERTH_NO',:OLD.PAX_BERTH_NO,:NEW.PAX_BERTH_NO,:OLD.SALES_PK);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'OFFICER_ACCNT',:OLD.OFFICER_ACCNT,:NEW.OFFICER_ACCNT,:OLD.SALES_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'BKNG_STATUS',:OLD.BKNG_STATUS,:NEW.BKNG_STATUS,:OLD.SALES_PK);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'PAX_STATUS',:OLD.PAX_STATUS,:NEW.PAX_STATUS,:OLD.SALES_PK);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'GROUP_ID',:OLD.GROUP_ID,:NEW.GROUP_ID,:OLD.SALES_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'TICKET_TYPE',:OLD.TICKET_TYPE,:NEW.TICKET_TYPE,:OLD.SALES_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'PAX_TYPE',:OLD.PAX_TYPE,:NEW.PAX_TYPE,:OLD.SALES_PK);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'PRICE_TYPE',:OLD.PRICE_TYPE,:NEW.PRICE_TYPE,:OLD.SALES_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'SALE_PRICE',:OLD.SALE_PRICE,:NEW.SALE_PRICE,:OLD.SALES_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'PRINT_COUNT',:OLD.PRINT_COUNT,:NEW.PRINT_COUNT,:OLD.SALES_PK);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'NO_SHOW_YN',:OLD.NO_SHOW_YN,:NEW.NO_SHOW_YN,:OLD.SALES_PK);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'PRINT_FLAG',:OLD.PRINT_FLAG,:NEW.PRINT_FLAG,:OLD.SALES_PK);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'CREATED_BY',:OLD.CREATED_BY,:NEW.CREATED_BY,:OLD.SALES_PK
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'CREATED_DATE',:OLD.CREATED_DATE,:NEW.CREATED_DATE,:OLD.SALES_PK
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'LAST_UPDATED_BY',:OLD.LAST_UPDATED_BY,:NEW.LAST_UPDATED_BY,:OLD.SALES_PK
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'LAST_UPDATED_DATE',:OLD.LAST_UPDATED_DATE,:NEW.LAST_UPDATED_DATE,:OLD.SALES_PK
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'TRANS_NUMBER',:OLD.TRANS_NUMBER,:NEW.TRANS_NUMBER,:OLD.SALES_PK);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'TRANS_DATE',:OLD.TRANS_DATE,:NEW.TRANS_DATE,:OLD.SALES_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'CHARGED_TO',:OLD.CHARGED_TO,:NEW.CHARGED_TO,:OLD.SALES_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'LANGUAGE',:OLD.LANGUAGE,:NEW.LANGUAGE,:OLD.SALES_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'NET_PRICE',:OLD.NET_PRICE,:NEW.NET_PRICE,:OLD.SALES_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'DISCOUNT',:OLD.DISCOUNT,:NEW.DISCOUNT,:OLD.SALES_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'REFUND_AMT',:OLD.REFUND_AMT,:NEW.REFUND_AMT,:OLD.SALES_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'PAYER_TYPE',:OLD.PAYER_TYPE,:NEW.PAYER_TYPE,:OLD.SALES_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'TRANSFERED_TO_SALES_PK',:OLD.TRANSFERED_TO_SALES_PK,:NEW.TRANSFERED_TO_SALES_PK,:OLD.SALES_PK);
--  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'NEVER_POST_FLAG',:OLD.NEVER_POST_FLAG,:NEW.NEVER_POST_FLAG,:OLD.SALES_PK);

  --shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'RRN',:OLD.RRN,:NEW.RRN,:OLD.SALES_PK);
  --shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'DATE_BOOKED',:OLD.DATE_BOOKED,:NEW.DATE_BOOKED,:OLD.SALES_PK);

end;


/
ALTER TRIGGER "SBSAPEX"."AD_SHEX_TOUR_SALES_HDR" ENABLE;
