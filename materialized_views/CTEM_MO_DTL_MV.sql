--------------------------------------------------------
--  DDL for Materialized View CTEM_MO_DTL_MV
--------------------------------------------------------

  CREATE MATERIALIZED VIEW "SBSAPEX"."CTEM_MO_DTL_MV" ("BRAND", "SHIP_CODE", "SHIP_NAME", "VOYAGE", "VOY_BEGIN_DATE", "MO_NO", "INV_ORD_NO", "DEPT_NAME", "SKU", "SKU_NAME", "CONTRACT_PRICE", "SUGG_VALUE", "ORDER_VALUE", "VALUE_DIFF", "DIFF_PRCNT", "SUGG_ORDER", "ORDER_QTY", "QTY_DIFF", "CONS_DAYS", "DAILY_CONS", "VOY_CONS", "PROJ_CONS", "ONHAND", "ONVO", "MO_DATE", "DLVRY_DATE", "DLVRY_DAYS", "DEPT_INVTRY_DAYS", "ORDER_DAYS", "USED_ORDER_DAYS", "PROJ_CONS_DAYS", "MIN_ORDER_DATE", "MAX_ORDER_DATE", "PAX_DAILY_CONS", "TOTAL_CONS", "TOTAL_PAX", "MIN_PAX_CNT", "MAX_PAX_CNT", "CONSUME_PISD_01", "CONSUME_PISD_02", "CONSUME_PISD_03", "CONSUME_PISD_04", "CONSUME_PISD_05", "CONSUME_PISD_06", "CONSUME_PISD_07", "CONSUME_PISD_08", "CONSUME_PISD_09", "CONSUME_PISD_10", "CONSUME_PISD_11", "CONSUME_PISD_12", "CONSUME_VALUE_01", "CONSUME_VALUE_02", "CONSUME_VALUE_03", "CONSUME_VALUE_04", "CONSUME_VALUE_05", "CONSUME_VALUE_06", "CONSUME_VALUE_07", "CONSUME_VALUE_08", "CONSUME_VALUE_09", "CONSUME_VALUE_10", "CONSUME_VALUE_11", "CONSUME_VALUE_12", "PAX_CNT_01", "PAX_CNT_02", "PAX_CNT_03", "PAX_CNT_04", "PAX_CNT_05", "PAX_CNT_06", "PAX_CNT_07", "PAX_CNT_08", "PAX_CNT_09", "PAX_CNT_10", "PAX_CNT_11", "PAX_CNT_12", "COMMENTS", "LAST_REFRESHED", "LOCATION_ID", "INV_HDR_MASTER_ORDER_PK", "INV_DTL_MASTER_ORDER_PK", "PRODUCT_ID", "RECO_BUDGET", "MAX_BUDGET", "EXPANDED_BUDGET")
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
  AS select  brand,
    ship_code,
    ship_name,
    voyage,
    voy_begin_date,
    mo_no,
    inv_ord_no,
    dept_name,
    sku,
    sku_name,
    contract_price,
    sugg_value,
    order_value,
    value_diff,
    diff_prcnt,
    sugg_order,
    order_qty,
    qty_diff,
    cons_days,
    daily_cons,
    voy_cons,
    proj_cons,
    onhand,
    onvo,
    mo_date,
    dlvry_date,
    dlvry_days,
    dept_invtry_days,
    order_days,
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
    comments,
    last_refreshed,
    location_id,
    inv_hdr_master_order_pk,
    inv_dtl_master_order_pk,
    product_id,
    reco_budget,
    max_budget,
    expanded_budget
   from ctem_tmp_mo_dtls
  where nvl(order_qty,0) != 0
    and nvl(sugg_order,0) != 0
    and nvl(max_budget,0) != 0;

   COMMENT ON MATERIALIZED VIEW "SBSAPEX"."CTEM_MO_DTL_MV"  IS 'snapshot table for snapshot SBSAPEX.CTEM_MO_DTL_MV';
