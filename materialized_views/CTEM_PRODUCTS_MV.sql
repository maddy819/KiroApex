--------------------------------------------------------
--  DDL for Materialized View CTEM_PRODUCTS_MV
--------------------------------------------------------

  CREATE MATERIALIZED VIEW "SBSAPEX"."CTEM_PRODUCTS_MV" ("BRAND", "CATEGORY_PK", "CATEGORY_NAME", "PRODUCT_ID", "PRODUCT_NAME", "PRODUCT_NAME_NUMBER", "INVENTORY_PACKAGE_PK", "INVTRY_PKG", "ISSUE_PACKAGE_PK", "ISSUE_PKG", "PRIM", "PRIMARY_PKG", "SECO", "SECO_PKG", "PRODUCT_ACTIVE", "PLU_NUMBER", "PRODUCT_TYPE", "WEIGHT_PACKAGE_PK", "WEIGHT_PKG", "WEIGHT_QTY", "SECO_CONV", "PRIM_CONV", "INV_TO_ISSUE_CONV", "RECIPE_3_PACKAGE_PK", "REC3_PKG", "RECIPE_4_PACKAGE_PK", "REC4_PKG", "RECIPE_5_PACKAGE_PK", "REC5_PKG", "INV_TO_RECIPE_3_CONV", "INV_TO_RECIPE_4_CONV", "INV_TO_RECIPE_5_CONV", "ALLERGEN_MILK_FLAG", "ALLERGEN_EGGS_FLAG", "ALLERGEN_FISH_FLAG", "ALLERGEN_SHELLFISH_FLAG", "ALLERGEN_TREE_NUTS_FLAG", "ALLERGEN_PEANUTS_FLAG", "ALLERGEN_WHEAT_FLAG", "ALLERGEN_SOYBEANS_FLAG", "CATEGORY", "SUBCATEGORY", "MICROCATEGORY", "LAST_TOUCH_DATE", "GL_NUMBER", "GL_DESCRIPTION", "GL_NUMBER_FOR_CGS")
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
  AS select brand,
       category_pk,
       category_name,
       product_id,
       product_name,
       product_name_number,
       inventory_package_pk,
       invtry_pkg,
       issue_package_pk,
       issue_pkg,
       prim,
       primary_pkg,
       seco,
       seco_pkg,
       product_active,
       plu_number,
       product_type,
       weight_package_pk,
       weight_pkg,
       weight_qty,
       seco_conv,
       prim_conv,
       inv_to_issue_conv,
       recipe_3_package_pk,
       rec3_pkg,
       recipe_4_package_pk,
       rec4_pkg,
       recipe_5_package_pk,
       rec5_pkg,
       inv_to_recipe_3_conv,
       inv_to_recipe_4_conv,
       inv_to_recipe_5_conv,
       ALLERGEN_MILK_FLAG              ,
       ALLERGEN_EGGS_FLAG              ,
       ALLERGEN_FISH_FLAG              ,
       ALLERGEN_SHELLFISH_FLAG         ,
       ALLERGEN_TREE_NUTS_FLAG         ,
       ALLERGEN_PEANUTS_FLAG           ,
       ALLERGEN_WHEAT_FLAG             ,
       ALLERGEN_SOYBEANS_FLAG         ,
       category,
       subcategory,
       microcategory,
       last_touch_date,
       gl_number,
       gl_description,
       gl_number_for_cgs
from ctem_products_v
;

   COMMENT ON MATERIALIZED VIEW "SBSAPEX"."CTEM_PRODUCTS_MV"  IS 'snapshot table for snapshot SBSAPEX.CTEM_PRODUCTS_MV';
