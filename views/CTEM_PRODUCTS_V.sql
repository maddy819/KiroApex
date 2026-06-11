--------------------------------------------------------
--  DDL for View CTEM_PRODUCTS_V
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."CTEM_PRODUCTS_V" ("BRAND", "CATEGORY_PK", "CATEGORY_NAME", "PRODUCT_ID", "PRODUCT_NAME", "PRODUCT_NAME_NUMBER", "INVENTORY_PACKAGE_PK", "INVTRY_PKG", "ISSUE_PACKAGE_PK", "ISSUE_PKG", "PRIM", "PRIMARY_PKG", "SECO", "SECO_PKG", "PRODUCT_ACTIVE", "PLU_NUMBER", "PRODUCT_TYPE", "WEIGHT_PACKAGE_PK", "WEIGHT_PKG", "WEIGHT_QTY", "SECO_CONV", "PRIM_CONV", "INV_TO_ISSUE_CONV", "RECIPE_3_PACKAGE_PK", "REC3_PKG", "RECIPE_4_PACKAGE_PK", "REC4_PKG", "RECIPE_5_PACKAGE_PK", "REC5_PKG", "INV_TO_RECIPE_3_CONV", "INV_TO_RECIPE_4_CONV", "INV_TO_RECIPE_5_CONV", "ALLERGEN_MILK_FLAG", "ALLERGEN_EGGS_FLAG", "ALLERGEN_FISH_FLAG", "ALLERGEN_SHELLFISH_FLAG", "ALLERGEN_TREE_NUTS_FLAG", "ALLERGEN_PEANUTS_FLAG", "ALLERGEN_WHEAT_FLAG", "ALLERGEN_SOYBEANS_FLAG", "CATEGORY", "SUBCATEGORY", "MICROCATEGORY", "ALLERGEN", "LAST_TOUCH_DATE", "GL_NUMBER", "GL_DESCRIPTION", "GL_NUMBER_FOR_CGS") AS 
  select 'PCL' brand,
       c.category_pk,
       c.category_name,
       p.product_id,
       p.product_name,
       p.product_name_number,
       p.inventory_package_pk,
       (select package_type from im_owner.t_package_type@ctpcl_shp_ax pkg where pkg.package_pk=p.inventory_package_pk) invtry_pkg,
        p.issue_package_pk,
       (select package_type from im_owner.t_package_type@ctpcl_shp_ax pkg where pkg.package_pk=p.issue_package_pk) issue_pkg,
       p.recipe_primary_package_pk prim,
       (select package_type from im_owner.t_package_type@ctpcl_shp_ax pkg where pkg.package_pk=p.recipe_primary_package_pk) primary_pkg,
       p.recipe_secondary_package_pk seco,
       (select package_type from im_owner.t_package_type@ctpcl_shp_ax pkg where pkg.package_pk=p.recipe_secondary_package_pk) seco_pkg,
       p.product_active,
       p.plu_number,
       p.product_type,
       p.weight_package_pk,
       (select package_type from im_owner.t_package_type@ctpcl_shp_ax pkg where pkg.package_pk=p.weight_package_pk) weight_pkg,
       (p.weight_qty),
       (p.inv_to_recipe_secondary_conv) seco_conv,
       (p.inv_to_recipe_primary_conv) prim_conv,
       (p.inv_to_issue_conv),
       p.recipe_3_package_pk,
       (select package_type from im_owner.t_package_type@ctpcl_shp_ax pkg where pkg.package_pk=p.recipe_3_package_pk) rec3_pkg,
       p.recipe_4_package_pk,
       (select package_type from im_owner.t_package_type@ctpcl_shp_ax pkg where pkg.package_pk=p.recipe_4_package_pk) rec4_pkg,
       p.recipe_5_package_pk,
       (select package_type from im_owner.t_package_type@ctpcl_shp_ax pkg where pkg.package_pk=p.recipe_5_package_pk) rec5_pkg,
       p.inv_to_recipe_3_conv,
       p.inv_to_recipe_4_conv,
       p.inv_to_recipe_5_conv,
       p.allergen_milk_flag              ,
       p.allergen_eggs_flag              ,
       p.allergen_fish_flag              ,
       p.allergen_shellfish_flag         ,
       p.allergen_tree_nuts_flag         ,
       p.allergen_peanuts_flag           ,
       p.allergen_wheat_flag             ,
       p.allergen_soybeans_flag         ,
       c.category_name category,
       c.subcategory_name subcategory,
       c.microcategory_name microcategory,
       --ctqv_upload_pkg.sku_with_allergen(p.product_id)
       null allergen,
       p.last_touch_date,
       gl_number,  gl_description,  gl_number_for_cgs
  from im_owner.t_gl@ctpcl_shp_ax g,
       im_owner.t_category@ctpcl_shp_ax c,
       im_owner.t_product_company@ctpcl_shp_ax p
 where c.category_pk = p.category_pk
   and c.gl_id=g.gl_id

;
