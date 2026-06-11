--------------------------------------------------------
--  Constraints for Table TEMP_VOY_ITINERARY
--------------------------------------------------------

  ALTER TABLE "SBSAPEX"."TEMP_VOY_ITINERARY" ADD CONSTRAINT "TEMP_VOY_ITINERARY_K" PRIMARY KEY ("SHIP_CODE", "VOYAGE_NO", "VOYAGE_DAY") ENABLE;
