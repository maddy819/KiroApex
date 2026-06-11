--------------------------------------------------------
--  Ref Constraints for Table EBA_UT_CHART_TASKS
--------------------------------------------------------

  ALTER TABLE "SBSAPEX"."EBA_UT_CHART_TASKS" ADD CONSTRAINT "EBA_UT_CHART_TASKS_FK" FOREIGN KEY ("PROJECT")
	  REFERENCES "SBSAPEX"."EBA_UT_CHART_PROJECTS" ("ID") ON DELETE CASCADE ENABLE;
