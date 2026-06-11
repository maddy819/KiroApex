--------------------------------------------------------
--  DDL for Materialized View CTEM_MASTER_ORDER_DTL_MV
--------------------------------------------------------

  CREATE MATERIALIZED VIEW "SBSAPEX"."CTEM_MASTER_ORDER_DTL_MV" ("BRAND", "LOCATION_ID", "SHIP_CODE", "SHIP_NAME", "VOYAGE", "INV_HDR_MASTER_ORDER_PK", "MSTR_NO", "MO_REFERENCE", "MO_DATE", "VOY_BEGIN_DATE", "DLVRY_DATE", "ORDER_DAYS", "CONS_TOTDAY", "SKU", "SKUNAME", "DEPARTMENT_NAME", "CONTRACT_PRICE", "SUGG_VALUE", "ORDER_VALUE", "VALUE_DIFF", "DIFF_PRCNT", "SUGG_ORDER", "ORDER_QTY", "QTY_DIFF", "DAILY_CONS", "VOY_CONS", "PROJ_CONS", "ON_HAND", "ON_VO", "COMMENTS", "SYSDATE")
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
  AS select 'PCL' brand, h.location_id,  l.alt_phone ship_code,
                  l.location_name ship_name,
                     f.cruise_number voyage,
                     h.inv_hdr_master_order_pk,h.transaction_number mstr_no,
                     h.invoice_order_number mo_reference,
                     trunc(h.invoice_order_date) mo_date,
                     trunc(f.begin_date) voy_begin_date,
                     trunc(h.anticipated_receive_date) dlvry_date,
                     h.num_days order_days,
                     h.consume_total_days cons_totday,
                     p.product_name_number sku,
                     p.product_name skuname,
                     dpt.department_name,
                     d.inventory_price  contract_price,
                     round(nvl(d.suggested_order,0) * nvl(d.inventory_price,0), 2) sugg_value,
                     round(nvl(d.quantity_requested,0) * nvl(d.inventory_price,0), 2) order_value,
                     round((nvl(d.quantity_requested,0) * nvl(d.inventory_price,0)) - (nvl(d.suggested_order,0) * nvl(d.inventory_price,0)), 2) value_diff,
                     case
                      when nvl(d.suggested_order,0) = 0 and nvl(d.quantity_requested,0) > 0 then
                         'check value'
                      --when d.suggested_order > 0 and d.quantity_requested >= 0 then to_char ((d.quantity_requested-d.suggested_order)/d.suggested_order * 100, '99,990.00')||'%'
                      --else to_char (0, '99,990.00')||'%'
                      --depending on apex, above 2 lines may require to remove [* 100] and format without [%] sign
                      when nvl(d.suggested_order,0) > 0 and nvl(d.quantity_requested,0) >= 0 and nvl(d.inventory_price,0) > 0 then
                        to_char (((d.quantity_requested * d.inventory_price)-(d.suggested_order * d.inventory_price))/
                               (d.suggested_order * d.inventory_price), '99,990.00')
                     else
                        to_char (0.00, '99,990.00')
                     end diff_prcnt,
                     round (nvl(d.suggested_order,0), 2) sugg_order,
                     round (nvl(d.quantity_requested,0),2) order_qty,
                     case
                       when nvl(d.suggested_order,0) >= 0 and nvl(d.quantity_requested,0) > 0 then round(nvl(d.quantity_requested,0) - nvl(d.suggested_order,0), 2)
                       when nvl(d.suggested_order,0) > 0 and nvl(d.quantity_requested,0) = 0 then 0
                       else 0
                     end qty_diff,
                     round (d.daily_average, 2) daily_cons,
                     round (average_1_period, 2) voy_cons,
                     round (d.daily_average * (h.num_days + (h.anticipated_receive_date - h.master_date) )) proj_cons,
                     d.on_hand on_hand,
                     (vo_qty_01+vo_qty_02+vo_qty_03+vo_qty_04+vo_qty_05+vo_qty_06+vo_qty_07+vo_qty_08+vo_qty_09+vo_qty_10+vo_qty_11+vo_qty_12) on_vo,
                     o.comments comments,
                     sysdate
              from t_inv_hdr_master_order@ctpcl_shp_ax h,
                   t_inv_dtl_master_order@ctpcl_shp_ax d,
                   t_profile@ctpcl_shp_ax  f,
                   t_product_company@ctpcl_shp_ax p,
                   t_location@ctpcl_shp_ax            l,
                   t_master_order_comments@ctpcl_shp_ax o,
                    (select 'PCL' brand, pcd.product_id, ld.location_id, ld.department_name
                     from t_product_company_co_dept@ctpcl_shp_ax pcd,
                          t_company_department@ctpcl_shp_ax cd,
                          t_location_department@ctpcl_shp_ax ld
                    where cd.company_department_pk=pcd.company_department_pk
                      and ld.company_department_pk=cd.company_department_pk
                      and pcd.location_id=1
                      and nvl(pcd.active_flag,'N')='Y') dpt
              where 1=1
                and l.location_id=h.location_id
                and d.inv_hdr_master_order_pk = h.inv_hdr_master_order_pk
                and p.product_id = d.product_id
                and o.inv_dtl_master_order_pk(+) = d.inv_dtl_master_order_pk
                and o.location_id(+) = d.location_id
                and f.profile_pk = h.profile_pk
                and dpt.location_id=h.location_id
                and dpt.product_id=d.product_id
                and dpt.brand='PCL'
                and h.master_date >=to_date(sysdate) - 60
                and h.inventory_type_status !=4
;

   COMMENT ON MATERIALIZED VIEW "SBSAPEX"."CTEM_MASTER_ORDER_DTL_MV"  IS 'snapshot table for snapshot SBSAPEX.CTEM_MASTER_ORDER_DTL_MV';
