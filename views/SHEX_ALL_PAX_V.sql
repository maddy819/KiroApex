--------------------------------------------------------
--  DDL for View SHEX_ALL_PAX_V
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."SHEX_ALL_PAX_V" ("VOYAGE", "SHIP_CODE", "TITLE", "FIRST_NAME", "LAST_NAME", "BOOKING_NO", "BIRTH_DATE", "AGE", "CABIN", "SECTION", "SECTION_NO", "CABIN_CLASS", "EMBARKDATE", "DISEMBARKDATE", "EMBARK_PORT_CODE", "DEBARK_PORT_CODE", "STATUS", "GROUP_ID", "PID", "TWID", "LOYALTYLEVEL", "PAX_TYPE", "LANGUAGE_CODE", "MED_DIET_COMMENT", "NATIONALITY", "SSWS_ACCNT_TYPE") AS 
  select p.voyage,
       p.ship_code,
       p.title,
       p.first_name,
       p.last_name,
       p.booking_no,
       p.birth_date,
       floor(months_between(trunc(sysdate), p.birth_date) / 12) age,
       p.cabin,
       c.section,
       c.section_no, /*--- 01/28/2015 rnp added section_no*/
       c.cabin_class,
       p.embarkdate,
       p.disembarkdate,
       p.embark_port_code,
       p.debark_port_code,
       p.pax_status status,
       p.group_id,
       p.pid,
       p.twid,
       /*---p.loyaltylevel, --- 01/19/2015 rnp disabled */
       p.loyalty_tier_current loyaltylevel, /*--- 01/19/2015 rnp use this column instead*/
       'P' pax_type,
       p.language_code, /*--- 03/19/2015 rnp*/
      /* MEDICAL_COMMENT, --03/18/2015 lc
       MISC_COMMENT,
       TW_CODE,
       MEAL_PREF,
       WHEELCHAIR_FLAG,
       CRUISES_TAKEN,
       TOUR_COMMENT,
       CABIN_COMMENT,
       GROUP_COMMENT,
       WHEELCHAIR_COMMENT,
       NOT_ONBOARD_COMMENT,*/
       MED_DIET_COMMENT, nationality,
       'P' ssws_accnt_type
  from shex_pax_list p,
       shex_cabin c
where p.cabin = c.cabin(+)
  and (p.ship_code,p.voyage,p.booking_no) not in (select ship_code, voyage, booking_no from shex_crew_list)
/*---and substr(booking_no,1,1)!='$'*/
UNION ALL
    SELECT p.voyage,
      p.ship_code,
      p.title,
      p.first_name,
      p.last_name,
      p.booking_no,
      p.birth_date,
      floor(months_between(trunc(sysdate), p.birth_date) / 12) age,
      p.cabin,
      c.section,
      c.section_no,
      c.cabin_class,
      p.embarkdate,
      p.disembarkdate,
      p.embark_port_code,
      p.debark_port_code,
      'E' status,
      p.group_id,
      p.pid,
      p.twid,
      p.loyalty_tier_current loyaltylevel,
      'P' pax_type,
      p.language_code,
      null MED_DIET_COMMENT, null nationality,
      'C' ssws_accnt_type
    FROM
      shex_crew_list p,
      shex_cabin c
    WHERE p.cabin = c.cabin(+)
union all
select voyage,
       ship_code,
       null title,
       first_name,
       last_name,
       to_char(account_no) booking_no,
       null birth_date,
       null age,
       null cabin,
       null section,
       null section_no,
       null cabin_class,
       embarkdate,
       disembarkdate,
       null embark_port_code,
       null debark_port_code,
       ofc_status status,
       null group_id,
       null pid,
       null twid,
       null loyaltylevel,
       'O' pax_type,
       null language_code,
       /*null MEDICAL_COMMENT, --03/18/2015 lc
       null MISC_COMMENT,
       null TW_CODE,
       null MEAL_PREF,
       null WHEELCHAIR_FLAG,
       null CRUISES_TAKEN,
       null TOUR_COMMENT,
       null CABIN_COMMENT,
       null GROUP_COMMENT,
       null WHEELCHAIR_COMMENT,
       null NOT_ONBOARD_COMMENT,*/
       null MED_DIET_COMMENT,
       null nationality,
       'O' ssws_accnt_type
from shex_ofc_list
union all
select voyage,
       ship_code,
       null title,
       first_name, /*-- 10/17/2014 jl, set from null to booking_no during update, need it to avoid duplicated last names conflict*/
       last_name,
       booking_no,
       null birth_date,
       null age,
       cabin,
       null section,
       null section_no,
       null cabin_class,
       embarkdate,
       disembarkdate,
       null embark_port_code,
       null debark_port_code,
       status,
       /*---pax_status,*/
       null group_id,
       null pid,
       null twid,
       null loyaltylevel,
       'S' pax_type,
       null language_code,
       /*null MEDICAL_COMMENT, --03/18/2015 lc
       null MISC_COMMENT,
       null TW_CODE,
       null MEAL_PREF,
       null WHEELCHAIR_FLAG,
       null CRUISES_TAKEN,
       null TOUR_COMMENT,
       null CABIN_COMMENT,
       null GROUP_COMMENT,
       null WHEELCHAIR_COMMENT,
       null NOT_ONBOARD_COMMENT,*/
       null MED_DIET_COMMENT,
       null nationality,
       'S' ssws_accnt_type
/*---from shex_pax_list
---where substr(booking_no,1,1)='$'*/
from shex_spclaccnt_list
;
