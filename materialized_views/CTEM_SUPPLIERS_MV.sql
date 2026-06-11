--------------------------------------------------------
--  DDL for Materialized View CTEM_SUPPLIERS_MV
--------------------------------------------------------

  CREATE MATERIALIZED VIEW "SBSAPEX"."CTEM_SUPPLIERS_MV" ("BRAND", "LOCATION_ID", "LOCATION_CODE", "LOCATION_NAME", "SHIPCODE", "SUPPLY_ID", "SUPPLY_CODE", "SUPPLY_ACCOUNT_NUMBER", "SUPPLY_NAME", "DEPARTMENT_CODE", "DEPARTMENT_NAME", "SUPPLY_TYPE", "SUPPLY_ACTIVE", "SUPPLY_CURRENCY_PK", "CURRENCY_CODE", "SUP_LAST_TOUCHED", "SUP_POS_LAST_TOUCHED", "POS_LAST_TOUCHED", "POS_NUMBER", "POS_DESCRIPTION")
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
  AS select 'PCL' brand,
       l.location_id,
       l.location_code,
       l.location_name,
       l.alt_phone shipcode,
       s.supply_id,
       s.supply_code,
       s.supply_account_number,
       s.supply_name,
       d.department_code,
       d.department_name,
       s.supply_type,
       s.supply_active,
       s.supply_currency_pk,
       c.currency_code,
       s.last_touch_date sup_last_touched,
       sp.last_touch_date sup_pos_last_touched,
       p.last_touch_date pos_last_touched,
       p.pos_number,
       p.pos_description
from im_owner.t_supply@ctpcl_shp_ax s,
     im_owner.t_supply_pos@ctpcl_shp_ax sp,
     im_owner.t_pos@ctpcl_shp_ax p,
     im_owner.t_location_department@ctpcl_shp_ax d,
     im_owner.t_currency@ctpcl_shp_ax c,
     im_owner.t_location@ctpcl_shp_ax l
where s.location_id = d.location_id(+)
and s.location_department_pk=d.location_department_pk(+)
and s.location_id=l.location_id
and s.supply_currency_pk=c.currency_pk
and l.location_active='Y'
and s.location_id=sp.location_id(+)
and s.supply_id=sp.supply_id(+)
and sp.location_id=p.location_id(+)
and sp.pos_pk=p.pos_pk(+)
;

   COMMENT ON MATERIALIZED VIEW "SBSAPEX"."CTEM_SUPPLIERS_MV"  IS 'snapshot table for snapshot SBSAPEX.CTEM_SUPPLIERS_MV';
