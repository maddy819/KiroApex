--------------------------------------------------------
--  DDL for View CTEM_PROJ_PAXCNT_V
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."CTEM_PROJ_PAXCNT_V" ("CRUISE_NUMBER", "POST_INV_SCHEDULED_DATE", "BEGIN_DATE", "END_DATE", "PROFILE_CALENDAR_DATE", "VOYSTAT", "PAX_CNT_SOURCE", "TOTAL_PAX_CNT", "CNT_EMB", "CNT_DIS", "VOY_DAY_DATE", "LOCATION_ID") AS 
  select prf.cruise_number,
       prf.post_inv_scheduled_date,
       prf.begin_date,
       prf.end_date,
       prcl.profile_calendar_date,
       ctem_ship_build_mv_pkg.getVoyStatus(prf.location_id, prf.cruise_number) voystat,
       nvl((case
         when CTEM_SHIP_BUILD_MV_PKG.getVoyStatus(prf.location_id, prf.cruise_number) ='P' then
            'CT'
         when CTEM_SHIP_BUILD_MV_PKG.getVoyStatus(prf.location_id, prf.cruise_number) ='C' then
            'SS'
         when CTEM_SHIP_BUILD_MV_PKG.getVoyStatus(prf.location_id, prf.cruise_number) ='F' and CTEM_SHIP_BUILD_MV_PKG.existVoySS(prf.begin_date)='Y' then
            'SS'
         when CTEM_SHIP_BUILD_MV_PKG.getVoyStatus(prf.location_id, prf.cruise_number) ='F' and CTEM_SHIP_BUILD_MV_PKG.existVoySS(prf.begin_date)!='Y' then
           'COGNOS'
       else
            'DFLT'
       end),'DFLT') pax_cnt_source,
       nvl((case
         when CTEM_SHIP_BUILD_MV_PKG.getVoyStatus(prf.location_id, prf.cruise_number) ='P' then
           nvl(prcl.act_adult_count, 0) + nvl(prcl.act_children_count, 0)
         when CTEM_SHIP_BUILD_MV_PKG.getVoyStatus(prf.location_id, prf.cruise_number) ='C' then
          case when prcl.profile_calendar_date=prf.begin_date then
           CTEM_SHIP_BUILD_MV_PKG.getFirstDayPaxCnt(prf.begin_date)
          else
           c.running_total
          end
         when CTEM_SHIP_BUILD_MV_PKG.getVoyStatus(prf.location_id, prf.cruise_number) ='F' and CTEM_SHIP_BUILD_MV_PKG.existVoySS(prf.begin_date)='Y' then
          case when prcl.profile_calendar_date=prf.begin_date then
           CTEM_SHIP_BUILD_MV_PKG.getFirstDayPaxCnt(prf.begin_date)
          else
           c.running_total
          end
         when CTEM_SHIP_BUILD_MV_PKG.getVoyStatus(prf.location_id, prf.cruise_number) ='F' and CTEM_SHIP_BUILD_MV_PKG.existVoySS(prf.begin_date)!='Y' then
           case when CTEM_SHIP_BUILD_MV_PKG.getCognosPaxCnt(prf.cruise_number,prf.begin_date)=0 then to_number(nvl(ctem_get_param('SHIP_CAPACITY'),0)) else CTEM_SHIP_BUILD_MV_PKG.getCognosPaxCnt(prf.cruise_number,prf.begin_date) end
       else
         to_number(nvl(ctem_get_param('SHIP_CAPACITY'),0))
       end), to_number(nvl(ctem_get_param('SHIP_CAPACITY'),0))) total_pax_cnt,
       cnt_emb,
       cnt_dis,
       voy_day_date,
       prf.location_id
  from t_profile_calendar@ctpcl_shp_ax prcl,
       t_profile@ctpcl_shp_ax         prf,
       t_location@ctpcl_shp_ax         loc,
       t_itinerary@ctpcl_shp_ax       itn,
       t_city@ctpcl_shp_ax           city,
       ctem_ss_paxcnt_v                c
  where prcl.location_id = prf.location_id
    and prcl.profile_pk = prf.profile_pk
    and loc.location_id = prf.location_id
    and itn.itinerary_pk = prf.itinerary_pk
    and city.city_pk = itn.embarkation_city_pk
    and prcl.profile_calendar_date=c.voy_day_date(+)
    and prf.begin_date=c.embarkdate(+)
    order by profile_calendar_date, post_inv_scheduled_date, c.embarkdate
		
;
