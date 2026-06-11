--------------------------------------------------------
--  DDL for View CTEM_MO_V
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."CTEM_MO_V" ("BRAND", "LOCATION_ID", "SHIP_CODE", "SHIP_NAME", "VOYAGE", "DLVRY_DATE", "XDAYS", "CONS_DAYS", "MSTR_ORDER", "REFNO", "DEPARTMENT_NAME", "STATUS", "BUDGET", "ACTUAL", "LAST_REFRESHED", "INV_HDR_MASTER_ORDER_PK", "MASTER_DATE", "MASTER_USER", "LAST_TOUCH_DATE") AS 
  select 'PCL' brand,
      l.location_id,
      l.alt_phone ship_code,
      l.location_name ship_name,
      p.cruise_number voyage,
      trunc(h.anticipated_receive_date) dlvry_date,
      h.num_days xdays,
      h.consume_total_days cons_days,
      h.transaction_number mstr_order,
      h.invoice_order_number refno,
      dpt.department_name,
      case
        when h.inventory_type_status = 0 then
         'created'
        when h.inventory_type_status = 1 then
         'not sent'
        when h.inventory_type_status = 2 then
         'submitted'
        when h.inventory_type_status = 4 then
         'canceled'
        when h.inventory_type_status = 6 then
         'parsed'
        when h.inventory_type_status = 25 then
         'confirmed'
        else
         'invalid'
      end status,
      round(sum(d.suggested_order * d.inventory_price), 0) budget,
      round(sum(d.quantity_requested * d.inventory_price), 0) actual,
      sysdate last_refreshed,
      h.inv_hdr_master_order_pk,
      h.master_date,
      h.master_user,
      h.last_touch_date
 from t_inv_hdr_master_order@ctpcl_shp_ax h,
      t_inv_dtl_master_order@ctpcl_shp_ax d,
      t_profile@ctpcl_shp_ax p,
      t_location@ctpcl_shp_ax l,
      (select 'PCL' brand,
              pcd.product_id,
              ld.location_id,
              ld.department_name
         from t_product_company_co_dept@ctpcl_shp_ax pcd,
              t_company_department@ctpcl_shp_ax      cd,
              t_location_department@ctpcl_shp_ax     ld
        where cd.company_department_pk =
              pcd.company_department_pk
          and ld.company_department_pk =
              cd.company_department_pk
          and pcd.location_id = 1) dpt
where h.inv_hdr_master_order_pk = d.inv_hdr_master_order_pk
  and h.profile_pk = p.profile_pk
  and h.location_id = l.location_id
  and dpt.location_id = l.location_id
  and dpt.product_id = d.product_id
  and dpt.brand = 'PCL'
  and h.inventory_type_status < 3
  and l.location_active = 'Y'
  and h.anticipated_receive_date >= to_date(sysdate) - 60
group by l.location_id,
         l.location_name,
         l.alt_phone,
         p.cruise_number,
         trunc(h.anticipated_receive_date),
         h.num_days,
         dpt.department_name,
         h.consume_total_days,
         h.transaction_number,
         h.invoice_order_number,
         h.inventory_type_status,
         h.inv_hdr_master_order_pk,
         h.master_date,
         h.master_user,
         h.last_touch_date

;
