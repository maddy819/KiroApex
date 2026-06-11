--------------------------------------------------------
--  Ref Constraints for Table EMP
--------------------------------------------------------

  ALTER TABLE "SBSAPEX"."EMP" ADD FOREIGN KEY ("MGR")
	  REFERENCES "SBSAPEX"."EMP" ("EMPNO") ENABLE;
  ALTER TABLE "SBSAPEX"."EMP" ADD FOREIGN KEY ("DEPTNO")
	  REFERENCES "SBSAPEX"."DEPT" ("DEPTNO") ENABLE;
