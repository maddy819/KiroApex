--------------------------------------------------------
--  DDL for Materialized View SHEX_PAX_LIST_MV
--------------------------------------------------------

  CREATE MATERIALIZED VIEW "SBSAPEX"."SHEX_PAX_LIST_MV" ("VOYAGE", "SHIP_CODE", "TITLE", "FIRST_NAME", "LAST_NAME", "BOOKING_NO", "BIRTH_DATE", "AGE", "CABIN", "SECTION", "SECTION_NO", "EMBARKDATE", "DISEMBARKDATE", "EMBARK_PORT_CODE", "DEBARK_PORT_CODE", "STATUS", "GROUP_ID", "PID", "TWID", "LOYALTYLEVEL", "PAX_TYPE", "LANGUAGE_CODE", "SSWS_ACCNT_TYPE")
  SEGMENT CREATION IMMEDIATE
  ORGANIZATION HEAP PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "SBSAX_DATA" 
  BUILD IMMEDIATE
  USING INDEX 
  REFRESH FORCE ON DEMAND
  USING DEFAULT LOCAL ROLLBACK SEGMENT
  USING ENFORCED CONSTRAINTS DISABLE ON QUERY COMPUTATION DISABLE QUERY REWRITE
  AS WITH w_voyage as (
SELECT voyage_no FROM shex_voyage WHERE shex_voy_status IN ('ACTIVE_BOOKING', 'ADVANCED_BOOKING')
)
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
      p.embarkdate,
      p.disembarkdate,
      p.embark_port_code,
      p.debark_port_code,
      p.pax_status status,
      p.group_id,
      p.pid,
      p.twid,
      p.loyalty_tier_current loyaltylevel,
      'P' pax_type,
      p.language_code,
      'P' ssws_accnt_type
    FROM
      shex_pax_list p,
      shex_cabin c
    WHERE p.voyage  IN (SELECT voyage_no FROM w_voyage )
    AND p.cabin = c.cabin(+)
    AND p.pax_status in ('Y', 'E', 'C')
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
      'C' ssws_accnt_type
    FROM
      shex_crew_list p,
      shex_cabin c
    WHERE p.voyage  IN (SELECT voyage_no FROM w_voyage )
    AND p.cabin = c.cabin(+)
    AND p.pax_status in ('Y')
    UNION ALL
    SELECT
      voyage,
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
      'O' ssws_accnt_type
    FROM shex_ofc_list
    WHERE voyage  IN (SELECT voyage_no FROM w_voyage )
    AND ofc_status = 'A'
    UNION ALL
    SELECT
      voyage,
      ship_code,
      null title,
      first_name,
      last_name,
      booking_no,
      null birth_date,
      null age,
      cabin,
      null section,
      null section_no,
      embarkdate,
      disembarkdate,
      null embark_port_code,
      null debark_port_code,
      status,
      null group_id,
      null pid,
      null twid,
      null loyaltylevel,
      'S' pax_type,
      null language_code,
      'S' ssws_accnt_type
    FROM shex_spclaccnt_list
    WHERE voyage IN (SELECT voyage_no FROM w_voyage )
    AND status = 'Y';

   COMMENT ON MATERIALIZED VIEW "SBSAPEX"."SHEX_PAX_LIST_MV"  IS 'snapshot table for snapshot SBSAPEX.SHEX_PAX_LIST_MV';
