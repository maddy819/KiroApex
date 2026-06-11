--------------------------------------------------------
--  Ref Constraints for Table SHEX_TOURMSTR_DTL
--------------------------------------------------------

  ALTER TABLE "SBSAPEX"."SHEX_TOURMSTR_DTL" ADD CONSTRAINT "SHEX_TOURMSTR_DTL_F1" FOREIGN KEY ("TOUR_HDR_PK")
	  REFERENCES "SBSAPEX"."SHEX_TOURMSTR_HDR" ("TOUR_HDR_PK") ENABLE;
