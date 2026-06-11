--------------------------------------------------------
--  Ref Constraints for Table AXAM_ROLES
--------------------------------------------------------

  ALTER TABLE "SBSAPEX"."AXAM_ROLES" ADD CONSTRAINT "AXAM_ROLES_CON" FOREIGN KEY ("AXAM_PARENT_ROLE_NUM")
	  REFERENCES "SBSAPEX"."AXAM_ROLES" ("AXAM_ROLE_NUM") ENABLE;
