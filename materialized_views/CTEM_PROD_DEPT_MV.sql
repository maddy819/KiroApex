--------------------------------------------------------
--  DDL for Materialized View CTEM_PROD_DEPT_MV
--------------------------------------------------------

  CREATE MATERIALIZED VIEW "SBSAPEX"."CTEM_PROD_DEPT_MV" ("BRAND", "PRODUCT_ID", "LOCATION_ID", "DEPARTMENT_NAME")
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
  AS select 'PCL' brand, pcd.product_id, ld.location_id, ld.department_name
                     from t_product_company_co_dept@ctpcl_shp_ax pcd,
                          t_company_department@ctpcl_shp_ax cd,
                          t_location_department@ctpcl_shp_ax ld
                    where cd.company_department_pk=pcd.company_department_pk
                      and ld.company_department_pk=cd.company_department_pk
                      and pcd.location_id=1
                      and nvl(pcd.active_flag,'N')='Y'
                      and ld.location_id=341
;

   COMMENT ON MATERIALIZED VIEW "SBSAPEX"."CTEM_PROD_DEPT_MV"  IS 'snapshot table for snapshot SBSAPEX.CTEM_PROD_DEPT_MV';
