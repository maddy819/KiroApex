--------------------------------------------------------
--  Ref Constraints for Table SHEX_PROMO_DTL
--------------------------------------------------------

  ALTER TABLE "SBSAPEX"."SHEX_PROMO_DTL" ADD CONSTRAINT "PROMO_FK" FOREIGN KEY ("TOUR_DTL_PK")
	  REFERENCES "SBSAPEX"."SHEX_TOURMSTR_DTL" ("TOUR_DTL_PK") ENABLE;
