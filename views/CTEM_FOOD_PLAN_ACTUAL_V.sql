--------------------------------------------------------
--  DDL for View CTEM_FOOD_PLAN_ACTUAL_V
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."CTEM_FOOD_PLAN_ACTUAL_V" ("VOY_TYPE", "BRAND", "LOCATION_ID", "LOCATION_CODE", "LOCATION_NAME", "SHIP_CODE", "POLAR_VOYAGE", "CRUISE_NUMBER", "BEGIN_DATE", "END_DATE", "DEPT", "DIM_ACCOUNT", "DLY_PCD", "PLAN_PCD", "LAST_REFRESHED") AS 
  with voy_cost as (select distinct brand, shipcode ship_code, voyage ct_voyage , dept,
                         case when nvl(total_pax_count,0)=0 then
                              0
                         else
                           total_amt/nvl(total_pax_count,1)
                         end dly_pcd
                    from ctem_cost_summary
                   where dept='Food Dept'  ),
     voy_plan as (select brand,
                         ship_code,
                         polar_voyage,
                         ct_voyage,
                         dim_account,
                         sum(plan_voy/head_count) plan_pcd
                    from (select brand,
                         ship_code,
                         voyage polar_voyage,
                         ct_voyage,
                         dim_account,
                         nvl(plan_voy,0) plan_voy,
                         nvl(head_count,0) head_count
                   from ctem_plan
                   where nvl(head_count,0)!=0)
                group by brand,
                         ship_code,
                         polar_voyage,
                         ct_voyage,
                         dim_account)
select  v.voy_type,
        v.brand,
        v.location_id,
        v.location_code,
        v.location_name,
        v.ship_code,
        p.polar_voyage,
        v.cruise_number,
        v.begin_date,
        v.end_date,
        c.dept,
        p.dim_account,
        c.dly_pcd,
        p.plan_pcd,
        sysdate last_refreshed
  from ctem_food_cost_voy_v v,
       voy_cost c,
       voy_plan p
 where v.brand=c.brand(+)
   and v.brand=p.brand(+)
   and v.ship_code=c.ship_code(+)
   and v.ship_code=p.ship_code(+)
   and v.cruise_number=c.ct_voyage(+)
   and v.cruise_number=p.ct_voyage(+)

;
