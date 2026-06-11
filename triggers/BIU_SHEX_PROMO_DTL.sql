--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_PROMO_DTL
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_PROMO_DTL" 
  before insert or update on  "SHEX_PROMO_DTL"
  for each row

declare



begin

  if inserting then
    :NEW.Created_Date := sysdate;
    :NEW.Created_By := NVL(v('APP_USER'), USER);

    if :NEW."PROMO_ID" is null then
      select "SHEX_PROMO_DTL_SEQ".nextval into :NEW."PROMO_ID" from dual;
    end if;

  end if;

  if updating then
    :NEW.Last_Updated_Date := sysdate;
    :NEW.Last_Updated_By := NVL(v('APP_USER'), USER);


  end if;

end;


/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_PROMO_DTL" ENABLE;
