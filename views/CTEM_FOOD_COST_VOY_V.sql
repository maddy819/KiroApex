--------------------------------------------------------
--  DDL for View CTEM_FOOD_COST_VOY_V
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."CTEM_FOOD_COST_VOY_V" ("VOY_TYPE", "BRAND", "LOCATION_ID", "CRUISE_NUMBER", "BEGIN_DATE", "END_DATE", "LOCATION_CODE", "LOCATION_NAME", "SHIP_CODE", "POLAR_VOYAGE") AS 
  select voy_type, brand, location_id, cruise_number, begin_date, end_date, location_code, location_name, ship_code, null polar_voyage
  from (
select '1 past' voy_type, 'PCL' brand, location_id, cruise_number, begin_date, end_date, location_code, location_name, ship_code
 from (select location_id, cruise_number, begin_date, end_date, c_end_date, location_code, location_name, ship_code,
       RANK() OVER(PARTITION BY location_id ORDER BY location_id, end_date desc) voy_rank
  from (select f.location_id, f.cruise_number, f.begin_date, f.end_date, (select end_date from ctem_current_voyage_mv v where v.location_id=f.location_id) c_end_date,
               location_code, location_name, alt_phone ship_code
          from im_owner.t_profile@ctpcl_shp_ax f,
               im_owner.t_location@ctpcl_shp_ax l
         where f.location_id=l.location_id
           and l.ship_flag='Y'
           and l.location_active='Y')
 where end_date < c_end_Date)
where voy_rank <=30
union all
--- current
select '2 curr' voy_type, 'PCL' brand, f.location_id, f.cruise_number, f.begin_date, f.end_date,
       location_code, location_name, alt_phone ship_code
  from im_owner.t_profile @ctpcl_shp_ax   f,
       im_owner.t_location@ctpcl_shp_ax l
 where f.location_id=l.location_id
   and l.ship_flag='Y'
   and l.location_active='Y'
   and trunc(sysdate) between begin_date and end_date-1
union all
--- future
select '3 future' voy_type, 'PCL' brand, location_id, cruise_number, begin_date, end_date, location_code, location_name,  ship_code
  from
(select f.location_id, f.cruise_number, f.begin_date, f.end_date, l.location_code, l.location_name, l.alt_phone ship_code,
        RANK() OVER(PARTITION BY f.location_id ORDER BY f.location_id, f.end_date desc) voy_rank
  from im_owner.t_profile @ctpcl_shp_ax   f,
       im_owner.t_location@ctpcl_shp_ax l
 where f.location_id=l.location_id
   and l.ship_flag='Y'
   and l.location_active='Y'
   and end_date > trunc(sysdate)
   and trunc(sysdate) not between begin_date and end_date
)
where voy_rank <=3
 ) a
 order by 3,6

;
