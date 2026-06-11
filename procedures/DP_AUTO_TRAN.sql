--------------------------------------------------------
--  DDL for Procedure DP_AUTO_TRAN
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "SBSAPEX"."DP_AUTO_TRAN" (p_a IN CLOB) 
IS 
  PRAGMA AUTONOMOUS_TRANSACTION; -- This makes the transaction autonomous
BEGIN
  INSERT INTO my_tab (a) VALUES (p_a);
  COMMIT; -- Commit the autonomous transaction
EXCEPTION
  WHEN OTHERS THEN
    -- Rollback in case of error
    ROLLBACK;
    -- Optionally, log the error or raise an application-specific error
    RAISE;
END dp_auto_tran;

/
