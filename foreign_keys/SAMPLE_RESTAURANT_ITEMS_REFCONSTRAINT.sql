--------------------------------------------------------
--  Ref Constraints for Table SAMPLE_RESTAURANT_ITEMS
--------------------------------------------------------

  ALTER TABLE "SBSAPEX"."SAMPLE_RESTAURANT_ITEMS" ADD CONSTRAINT "SAMPLE_RESTAURANT_ITEMS_FR" FOREIGN KEY ("RESTAURANT_ID")
	  REFERENCES "SBSAPEX"."SAMPLE_RESTAURANT" ("ID") ENABLE;
