--------------------------------------------------------
--  DDL for Materialized View CTEM_PLAN_ACT_MV
--------------------------------------------------------

  CREATE MATERIALIZED VIEW "SBSAPEX"."CTEM_PLAN_ACT_MV" ("VOY_TYPE", "BRAND", "LOCATION_ID", "LOCATION_CODE", "LOCATION_NAME", "SHIP_CODE", "CRUISE_NUMBER", "POLAR_VOYAGE", "BEGIN_DATE", "END_DATE", "DEPT", "DIM_ACCOUNT", "DLY_PCD", "PLAN_PCD", "LAST_REFRESHED")
  SEGMENT CREATION IMMEDIATE
  ORGANIZATION HEAP PCTFREE 10 PCTUSED 40 INITRANS 1 MAXTRANS 255 
 NOCOMPRESS LOGGING
  STORAGE(INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645
  PCTINCREASE 0 FREELISTS 1 FREELIST GROUPS 1
  BUFFER_POOL DEFAULT FLASH_CACHE DEFAULT CELL_FLASH_CACHE DEFAULT)
  TABLESPACE "SBSAX_DATA" 
  BUILD IMMEDIATE
  USING INDEX 
  REFRESH COMPLETE ON DEMAND
  USING DEFAULT LOCAL ROLLBACK SEGMENT
  USING ENFORCED CONSTRAINTS DISABLE ON QUERY COMPUTATION DISABLE QUERY REWRITE
  AS select  voy_type,
        brand,
        location_id,
        location_code,
        location_name,
        ship_code,
        cruise_number,
        polar_voyage,
        begin_date,
        end_date,
        dept,
        dim_account,
        dly_pcd,
        plan_pcd,
        last_refreshed
from ctem_food_plan_actual_v
;

   COMMENT ON MATERIALIZED VIEW "SBSAPEX"."CTEM_PLAN_ACT_MV"  IS 'snapshot table for snapshot SBSAPEX.CTEM_PLAN_ACT_MV';
