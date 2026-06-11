--------------------------------------------------------
--  Ref Constraints for Table AXAM_APPLICATIONS
--------------------------------------------------------

  ALTER TABLE "SBSAPEX"."AXAM_APPLICATIONS" ADD CONSTRAINT "AXAM_APPLICATIONS_CON" FOREIGN KEY ("AXAM_PARENT_APP_NUM")
	  REFERENCES "SBSAPEX"."AXAM_APPLICATIONS" ("AXAM_APPLICATION_NUM") ENABLE;
