--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_TOUR_SALES_NXT_HDR
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_TOUR_SALES_NXT_HDR" 
  before insert or update on  "SHEX_TOUR_SALES_NXT_HDR"
  for each row
DECLARE
BEGIN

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
    :NEW.Created_By := NVL(v('APP_USER'), USER);

    if :NEW."SALES_PK" is null then
      select "SHEX_TOUR_SALES_NXT_HDR_SEQ".nextval into :NEW."SALES_PK" from dual;
    end if;
  end if;

  if updating then
    :NEW.Last_Updated_Date := sysdate;
    :NEW.Last_Updated_By := NVL(v('APP_USER'), USER);

    -- recalculate net_price based on sale_price + refund + cancel + discount
    -- refund, cancel and discount are negative amounts
    -- additionnal charges are positive amounts
    if nvl(:old.refund_amt, 0) != nvl(:new.refund_amt, 0) or
       nvl(:old.cancel_amt, 0) != nvl(:new.cancel_amt, 0) or
       nvl(:old.discount, 0) != nvl(:new.discount, 0)
    then
      :new.net_price := :new.sale_price + :new.refund_amt + :new.cancel_amt + :new.discount;
    end if;

  end if;

END;

/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_TOUR_SALES_NXT_HDR" ENABLE;
