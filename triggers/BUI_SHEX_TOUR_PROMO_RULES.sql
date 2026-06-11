--------------------------------------------------------
--  DDL for Trigger BUI_SHEX_TOUR_PROMO_RULES
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BUI_SHEX_TOUR_PROMO_RULES" 
  BEFORE INSERT OR UPDATE ON shex_tour_promo_rules
  FOR EACH ROW

BEGIN

  IF inserting THEN

    IF :NEW.stpr_id IS NULL THEN

      :NEW.stpr_id       := shex_tour_promo_rules_seq.NEXTVAL;
      :NEW.creation_date := SYSDATE;
    END IF;

  END IF;

  IF updating THEN
     :NEW.last_updated  := SYSDATE;
     :NEW.last_updated_by  := NVL(V('APP_USER'),USER);
  END IF;

END bui_shex_tour_promo_rules;


/
ALTER TRIGGER "SBSAPEX"."BUI_SHEX_TOUR_PROMO_RULES" ENABLE;
