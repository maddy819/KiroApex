--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_TOUR_SALES_HDR
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_TOUR_SALES_HDR" 
  before insert or update on  "SHEX_TOUR_SALES_HDR"
  for each row
DECLARE

  /******************************************************************************
    Author : Patrick Bélanger, Insum Solutions
    Date : 03/05/2015
    Description : Modified net_price calculation, it is now updated whenever
                  there's a modification to refund_amt, cancel_amt or discount.
  *****************************************************************************/

  p_type varchar2(1);
  p_table_desc varchar2(100);
BEGIN

  select nvl(comments,'Tour Sales Header') into p_table_desc
    from all_tab_comments
   where table_name='SHEX_TOUR_SALES_HDR';

  if inserting then
    if :NEW.ship_code is null then
      :NEW.ship_code := get_param('SHIP_RESCODE');
    end if;

    if :NEW.voyage_no is null and :NEW.tour_dtl_pk is not null then
      select voyage_no into :NEW.voyage_no
      from shex_tourmstr_dtl
      where tour_dtl_pk = :NEW.tour_dtl_pk and
                     rownum=1;
    end if;

    :NEW.Created_Date := sysdate;
    if :NEW.Created_by is null then --- rnp 8/16/2016 only if shex_sales_pkg.add_tour_sale is not passing any value for created_by
     --- rnp 7/17/2015 separate xplore users from pax booking
     if xplore_user(NVL(v('APP_USER'), USER)) = 'Y' then
      :NEW.Created_By := NVL(v('APP_USER'), USER);
     else
      :NEW.Created_By := 'SELF'; --- ipad
     end if;
    end if;

   if :NEW."SALES_PK" is null then
    select "SHEX_TOUR_SALES_HDR_SEQ".nextval into :NEW."SALES_PK" from dual;
   end if;

--    if :NEW."SALES_PK" is null then  --- 9/11 include ticket status default is 1 (Pending Print)
--      :NEW.STATUS_NUM:=1;
--    end if;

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

    -- recalculate net_price based on sale_price + refund + cancel + discount
    -- refund, cancel and discount are negative amounts
    -- additionnal charges are positive amounts
    if nvl(:old.refund_amt, 0) != nvl(:new.refund_amt, 0) or
       nvl(:old.cancel_amt, 0) != nvl(:new.cancel_amt, 0) or
       nvl(:old.discount, 0) != nvl(:new.discount, 0)
    then
      :new.net_price := :new.sale_price + :new.refund_amt + :new.cancel_amt + :new.discount;
    end if;

    p_type:='U';
  end if;

/*  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'PAX_BOOKING_NO',:OLD.PAX_BOOKING_NO,:NEW.PAX_BOOKING_NO,:OLD.SALES_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'BKNG_STATUS',:OLD.BKNG_STATUS,:NEW.BKNG_STATUS,:OLD.SALES_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'TICKET_TYPE',:OLD.TICKET_TYPE,:NEW.TICKET_TYPE,:OLD.SALES_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'PAX_TYPE',:OLD.PAX_TYPE,:NEW.PAX_TYPE,:OLD.SALES_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'SALE_PRICE',:OLD.SALE_PRICE,:NEW.SALE_PRICE,:OLD.SALES_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'PRINT_COUNT',:OLD.PRINT_COUNT,:NEW.PRINT_COUNT,:OLD.SALES_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'CHARGED_TO',:OLD.CHARGED_TO,:NEW.CHARGED_TO,:OLD.SALES_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'LANGUAGE',:OLD.LANGUAGE,:NEW.LANGUAGE,:OLD.SALES_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'NET_PRICE',:OLD.NET_PRICE,:NEW.NET_PRICE,:OLD.SALES_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'DISCOUNT',:OLD.DISCOUNT,:NEW.DISCOUNT,:OLD.SALES_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'REFUND_AMT',:OLD.REFUND_AMT,:NEW.REFUND_AMT,:OLD.SALES_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'PAYER_TYPE',:OLD.PAYER_TYPE,:NEW.PAYER_TYPE,:OLD.SALES_PK);
  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'TRANSFERED_TO_SALES_PK',:OLD.TRANSFERED_TO_SALES_PK,:NEW.TRANSFERED_TO_SALES_PK,:OLD.SALES_PK);*/
--  shex_log_audit(p_type,'SHEX_TOUR_SALES_HDR',p_table_desc,'STATUS_NUM',:OLD.STATUS_NUM,:NEW.STATUS_NUM,:OLD.SALES_PK); --- 9/11 rnp added new column for ticket status

END;
/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_TOUR_SALES_HDR" ENABLE;
