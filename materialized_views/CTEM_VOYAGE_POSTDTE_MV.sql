--------------------------------------------------------
--  DDL for Materialized View CTEM_VOYAGE_POSTDTE_MV
--------------------------------------------------------

  CREATE MATERIALIZED VIEW "SBSAPEX"."CTEM_VOYAGE_POSTDTE_MV" ("BRAND", "LOCA_TYPE", "LOCATION_ID", "ALT_PHONE", "LOCATION_CODE", "LOCATION_NAME", "POSTDATE", "STARTING_DATE", "ENDDATE", "VOYAGE")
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
  AS with pdate as (select 'PCL' brand,
                      location_id location_id,
                      MAX(p.post_inv_scheduled_date) postdate,
                      MAX(p.starting_date) starting_date,
                      MAX(p.ending_date) + 1 enddate
                 from t_post@ctpcl_shp_ax p
                group by location_id
                )
   select 'PCL' brand,
          decode(l.ship_flag,'Y','SHIP','WHSE') loca_type,
          l.location_id location_id,
          l.alt_phone alt_phone,
          l.location_code location_code,
          l.location_name location_name,
          postdate,
          starting_date,
          enddate,
          cruise_number voyage
          ---(select cruise_number from t_profile@ctpcl_shp_ax f where f.location_id = l.location_id and f.post_inv_scheduled_date=p.postdate)
     from pdate p,
          t_location@ctpcl_shp_ax l,
          t_profile@ctpcl_shp_ax f
    where p.location_id = l.location_id
      and p.brand='PCL'
      and l.location_active = 'Y'
      and f.location_id=l.location_id
      and f.post_inv_scheduled_date=p.postdate
;

   COMMENT ON MATERIALIZED VIEW "SBSAPEX"."CTEM_VOYAGE_POSTDTE_MV"  IS 'snapshot table for snapshot SBSAPEX.CTEM_VOYAGE_POSTDTE_MV';
