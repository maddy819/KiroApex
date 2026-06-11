--------------------------------------------------------
--  DDL for View SHEX_PAX_LIST_V
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."SHEX_PAX_LIST_V" ("VOYAGE", "SHIP_CODE", "TITLE", "FIRST_NAME", "LAST_NAME", "BOOKING_NO", "BIRTH_DATE", "AGE", "CABIN", "SECTION", "SECTION_NO", "EMBARKDATE", "DISEMBARKDATE", "EMBARK_PORT_CODE", "DEBARK_PORT_CODE", "STATUS", "GROUP_ID", "PID", "TWID", "LOYALTYLEVEL", "PAX_TYPE", "LANGUAGE_CODE", "SSWS_ACCNT_TYPE") AS 
  select VOYAGE,
       SHIP_CODE,
       TITLE,
       FIRST_NAME,
       LAST_NAME,
       BOOKING_NO,
       BIRTH_DATE,
       AGE,
       CABIN,
       SECTION,
       SECTION_NO,
       EMBARKDATE,
       DISEMBARKDATE,
       EMBARK_PORT_CODE,
       DEBARK_PORT_CODE,
       STATUS,
       GROUP_ID,
       PID,
       TWID,
       LOYALTYLEVEL,
       PAX_TYPE,
       LANGUAGE_CODE,
       SSWS_ACCNT_TYPE as ssws_accnt_type
  from shex_pax_list_mv
  where voyage = (select v('P30_VOYAGE') from dual)
;
