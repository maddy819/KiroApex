--------------------------------------------------------
--  DDL for View SHEX_VOY_LIST_V
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."SHEX_VOY_LIST_V" ("VOYAGENUMBER", "DISEMBARKDATE", "EMBARKDATE", "DISEMBARK_PORT", "EMBARK_PORT", "SHIP_CODE") AS 
  select voyage_no voyageNumber,
       disembark_date disembarkDate,
       embark_date embarkDate,
       disembark_port,
       embark_port,
       ship_code
  from shex_voyage
;
