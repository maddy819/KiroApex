--------------------------------------------------------
--  Ref Constraints for Table SHEX_RES_TICKETS
--------------------------------------------------------

  ALTER TABLE "SBSAPEX"."SHEX_RES_TICKETS" ADD CONSTRAINT "SHEX_RES_TICKETS_FK1" FOREIGN KEY ("RES_PK")
	  REFERENCES "SBSAPEX"."SHEX_RES" ("RES_PK") ENABLE;
