--------------------------------------------------------
--  Ref Constraints for Table SHEX_BOOKING_QUEUE
--------------------------------------------------------

  ALTER TABLE "SBSAPEX"."SHEX_BOOKING_QUEUE" ADD CONSTRAINT "SHEX_BOOKING_QUEUE_FK" FOREIGN KEY ("VOYAGE_NO", "TOUR_SUBCODE")
	  REFERENCES "SBSAPEX"."SHEX_TOURMSTR_DTL" ("VOYAGE_NO", "TOUR_SUBCODE") ENABLE;
