--------------------------------------------------------
--  Ref Constraints for Table SHEX_TOUR_LANGUAGE
--------------------------------------------------------

  ALTER TABLE "SBSAPEX"."SHEX_TOUR_LANGUAGE" ADD CONSTRAINT "SHEX_TOUR_LANGUAGE_F2" FOREIGN KEY ("LANGUAGE_ID")
	  REFERENCES "SBSAPEX"."SHEX_LANGUAGE" ("LANGUAGE_PK") ENABLE;
