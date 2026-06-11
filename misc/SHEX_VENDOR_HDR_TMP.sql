--------------------------------------------------------
--  DDL for Table SHEX_VENDOR_HDR_TMP
--------------------------------------------------------

  CREATE GLOBAL TEMPORARY TABLE "SBSAPEX"."SHEX_VENDOR_HDR_TMP" 
   (	"VENDOR_CODE" VARCHAR2(15 BYTE), 
	"VENDOR_NAME" VARCHAR2(100 BYTE), 
	"XPLORE_EMAIL_ADDRESS" VARCHAR2(2000 BYTE)
   ) ON COMMIT DELETE ROWS ;
