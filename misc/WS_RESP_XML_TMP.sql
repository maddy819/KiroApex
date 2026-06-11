--------------------------------------------------------
--  DDL for Table WS_RESP_XML_TMP
--------------------------------------------------------

  CREATE GLOBAL TEMPORARY TABLE "SBSAPEX"."WS_RESP_XML_TMP" 
   (	"XML_STRING" CLOB
   ) ON COMMIT DELETE ROWS 
 LOB ("XML_STRING") STORE AS BASICFILE (
  ENABLE STORAGE IN ROW CHUNK 8192 RETENTION 
  NOCACHE ) ;
