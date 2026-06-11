--------------------------------------------------------
--  DDL for View CTEM_MASTER_ORDER_HIST_V
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."CTEM_MASTER_ORDER_HIST_V" ("DISP_ORDER", "BRAND", "SHIP_CODE", "SHIP_NAME", "VOYAGE", "LOCATION_ID", "INV_HDR_MASTER_ORDER_PK", "MO_NO", "INV_ORD_NO", "MO_DATE", "VOY_BEGIN_DATE", "DLVRY_DATE", "ORDER_DAYS", "CONS_DAYS", "DEPT_NAME", "CATEGORY_NAME", "SUBCATEGORY", "MICROCATEGORY", "SKU", "SKU_NAME", "CONTRACT_PRICE", "BUDGET", "SUGG_VALUE", "ORDER_VALUE", "VALUE_DIFF", "DIFF", "DIFF_PRCNT_VALUE", "SUGG_ORDER", "ORDER_QTY", "QTY_DIFF", "DAILY_CONS", "VOY_CONS", "PROJ_CONS", "ONHAND", "ONVO", "COMMENTS", "LAST_REFRESHED", "STATUS", "RECO_BUDGET", "MAX_BUDGET", "DLVRY_DAYS", "DEPT_INVTRY_DAYS", "USED_ORDER_DAYS", "PROJ_CONS_DAYS", "MIN_ORDER_DATE", "MAX_ORDER_DATE", "PAX_DAILY_CONS", "TOTAL_CONS", "TOTAL_PAX", "MIN_PAX_CNT", "MAX_PAX_CNT", "CONSUME_PISD_01", "CONSUME_PISD_02", "CONSUME_PISD_03", "CONSUME_PISD_04", "CONSUME_PISD_05", "CONSUME_PISD_06", "CONSUME_PISD_07", "CONSUME_PISD_08", "CONSUME_PISD_09", "CONSUME_PISD_10", "CONSUME_PISD_11", "CONSUME_PISD_12", "CONSUME_VALUE_01", "CONSUME_VALUE_02", "CONSUME_VALUE_03", "CONSUME_VALUE_04", "CONSUME_VALUE_05", "CONSUME_VALUE_06", "CONSUME_VALUE_07", "CONSUME_VALUE_08", "CONSUME_VALUE_09", "CONSUME_VALUE_10", "CONSUME_VALUE_11", "CONSUME_VALUE_12", "PAX_CNT_01", "PAX_CNT_02", "PAX_CNT_03", "PAX_CNT_04", "PAX_CNT_05", "PAX_CNT_06", "PAX_CNT_07", "PAX_CNT_08", "PAX_CNT_09", "PAX_CNT_10", "PAX_CNT_11", "PAX_CNT_12", "INV_DTL_MASTER_ORDER_PK", "EXPANDED_BUDGET", "SEASON_PK", "BUDGET_REGION_CODE", "DIFF_PRCNT") AS 
  select x."DISP_ORDER",x."BRAND",x."SHIP_CODE",x."SHIP_NAME",x."VOYAGE",x."LOCATION_ID",x."INV_HDR_MASTER_ORDER_PK",x."MO_NO",x."INV_ORD_NO",x."MO_DATE",x."VOY_BEGIN_DATE",x."DLVRY_DATE",x."ORDER_DAYS",x."CONS_DAYS",x."DEPT_NAME",x."CATEGORY_NAME",x."SUBCATEGORY",x."MICROCATEGORY",x."SKU",x."SKU_NAME",x."CONTRACT_PRICE",x."BUDGET",x."SUGG_VALUE",x."ORDER_VALUE",x."VALUE_DIFF",x."DIFF",x."DIFF_PRCNT_VALUE",x."SUGG_ORDER",x."ORDER_QTY",x."QTY_DIFF",x."DAILY_CONS",x."VOY_CONS",x."PROJ_CONS",x."ONHAND",x."ONVO",x."COMMENTS",x."LAST_REFRESHED",x."STATUS",x."RECO_BUDGET",x."MAX_BUDGET",x."DLVRY_DAYS",x."DEPT_INVTRY_DAYS",x."USED_ORDER_DAYS",x."PROJ_CONS_DAYS",x."MIN_ORDER_DATE",x."MAX_ORDER_DATE",x."PAX_DAILY_CONS",x."TOTAL_CONS",x."TOTAL_PAX",x."MIN_PAX_CNT",x."MAX_PAX_CNT",x."CONSUME_PISD_01",x."CONSUME_PISD_02",x."CONSUME_PISD_03",x."CONSUME_PISD_04",x."CONSUME_PISD_05",x."CONSUME_PISD_06",x."CONSUME_PISD_07",x."CONSUME_PISD_08",x."CONSUME_PISD_09",x."CONSUME_PISD_10",x."CONSUME_PISD_11",x."CONSUME_PISD_12",x."CONSUME_VALUE_01",x."CONSUME_VALUE_02",x."CONSUME_VALUE_03",x."CONSUME_VALUE_04",x."CONSUME_VALUE_05",x."CONSUME_VALUE_06",x."CONSUME_VALUE_07",x."CONSUME_VALUE_08",x."CONSUME_VALUE_09",x."CONSUME_VALUE_10",x."CONSUME_VALUE_11",x."CONSUME_VALUE_12",x."PAX_CNT_01",x."PAX_CNT_02",x."PAX_CNT_03",x."PAX_CNT_04",x."PAX_CNT_05",x."PAX_CNT_06",x."PAX_CNT_07",x."PAX_CNT_08",x."PAX_CNT_09",x."PAX_CNT_10",x."PAX_CNT_11",x."PAX_CNT_12",x."INV_DTL_MASTER_ORDER_PK",x."EXPANDED_BUDGET",x."SEASON_PK",x."BUDGET_REGION_CODE",
       case
        when x.diff = -100 then
           'check value'
         else
          to_char(x.diff,'999,999.99')
       end diff_prcnt
 from
(select case
         when  nvl(reco_budget,0) = 0 and nvl(order_qty,0) > 0  then
          'Z'
         else
          'A'
       end disp_order,
       v.brand,
       v.ship_code,
       v.ship_name,
       v.voyage,
       v.location_id,
       v.inv_hdr_master_order_pk,
       v.mo_no,
       v.inv_ord_no,
       v.mo_date,
       v.voy_begin_date,
       v.dlvry_date,
       v.order_days,
       v.cons_days,
       v.dept_name,
       p.category_name,
       p.subcategory,
       p.microcategory,
       v.sku,
       v.sku_name,
       v.contract_price,
       nvl(v.sugg_value, 0) * (nvl(to_number(ctem_get_param('ADDTL_BUDGET')), 0)) budget,
       v.sugg_value,
       v.order_value,
       v.order_value - v.sugg_value value_diff,
       case
         when nvl(v.sugg_order,0) = 0 and nvl(v.order_qty,0) > 0 then
             -1 --'check value'
         when nvl(v.sugg_order,0) > 0 and nvl(v.order_qty,0) >= 0 then
             (v.order_value-v.sugg_value)/ (v.sugg_value)
         else
            0
       end  * 100 diff,
       null diff_prcnt_value,
       v.sugg_order,
       v.order_qty,
       v.qty_diff,
       v.daily_cons,
       v.voy_cons,
       v.proj_cons,
       v.onhand,
       v.onvo,
       v.comments,
       v.last_refreshed,
       h.status,
       reco_budget,
       max_budget,
       dlvry_days,
       dept_invtry_days,
       used_order_days,
       proj_cons_days,
       min_order_date,
       max_order_date,
       pax_daily_cons,
       total_cons,
       total_pax,
       min_pax_cnt,
       max_pax_cnt,
       consume_pisd_01,
       consume_pisd_02,
       consume_pisd_03,
       consume_pisd_04,
       consume_pisd_05,
       consume_pisd_06,
       consume_pisd_07,
       consume_pisd_08,
       consume_pisd_09,
       consume_pisd_10,
       consume_pisd_11,
       consume_pisd_12,
       consume_value_01,
       consume_value_02,
       consume_value_03,
       consume_value_04,
       consume_value_05,
       consume_value_06,
       consume_value_07,
       consume_value_08,
       consume_value_09,
       consume_value_10,
       consume_value_11,
       consume_value_12,
       pax_cnt_01,
       pax_cnt_02,
       pax_cnt_03,
       pax_cnt_04,
       pax_cnt_05,
       pax_cnt_06,
       pax_cnt_07,
       pax_cnt_08,
       pax_cnt_09,
       pax_cnt_10,
       pax_cnt_11,
       pax_cnt_12,
       inv_dtl_master_order_pk,
       expanded_budget,
       season_pk,
       budget_region_code
  from ctem_mo_hist_dtls v, ctem_mo_hist h, ctem_products_mv p
 where 1 = 1
   and h.mstr_order = v.mo_no
   and p.brand(+) = v.brand
   and p.product_name_number(+) = v.sku/*
   and v.dept_name like '%Food%'*/
 ) x
;
