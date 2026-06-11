--------------------------------------------------------
--  DDL for Trigger BIU_TPC_PROMO_CR_DTL
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_TPC_PROMO_CR_DTL" 
  before insert or update on TPC_PROMO_CREDIT_DETAILS
  for each row

BEGIN
  if inserting then
   if :NEW."TPC_PK" is null then
      select "TPC_PROMO_CR_DTL_SEQ".nextval into :NEW."TPC_PK" from dual;
   end if;

    :NEW.Created_Date := sysdate;
    :NEW.Created_By := NVL(v('APP_USER'), USER);

  elsif updating then

    :NEW.updated_Date := sysdate;
    :NEW.updated_By := NVL(v('APP_USER'), USER);

  end if;

END;

/
ALTER TRIGGER "SBSAPEX"."BIU_TPC_PROMO_CR_DTL" ENABLE;
