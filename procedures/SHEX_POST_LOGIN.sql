--------------------------------------------------------
--  DDL for Procedure SHEX_POST_LOGIN
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "SBSAPEX"."SHEX_POST_LOGIN" AS

BEGIN
  --shex_ws_pkg.set_current_voyage;
  set_current_voyage;
END SHEX_POST_LOGIN;

/
