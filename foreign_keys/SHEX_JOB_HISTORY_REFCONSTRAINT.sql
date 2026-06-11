--------------------------------------------------------
--  Ref Constraints for Table SHEX_JOB_HISTORY
--------------------------------------------------------

  ALTER TABLE "SBSAPEX"."SHEX_JOB_HISTORY" ADD CONSTRAINT "SHEX_JOB_HISTORY_FK1" FOREIGN KEY ("JOB_PK")
	  REFERENCES "SBSAPEX"."SHEX_JOB" ("JOB_PK") ENABLE;
