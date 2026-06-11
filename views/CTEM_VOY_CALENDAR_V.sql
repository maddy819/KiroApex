--------------------------------------------------------
--  DDL for View CTEM_VOY_CALENDAR_V
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."CTEM_VOY_CALENDAR_V" ("PROFILE_CALENDAR_PK", "PROFILE_CALENDAR_DATE_CHAR", "PROFILE_CALENDAR_DATE", "ACT_FOOD_CPP", "ACT_BAR_CPP", "ACT_PASSENGER_COUNT", "ACT_CREW_COUNT", "ACT_OFFICER_COUNT", "ACT_CONCESS_CASINO_COUNT", "ACT_CONCESS_OTHER_COUNT", "ACT_TOTAL_COUNT", "LOCATION_ID", "POST_INV_SCHEDULED_DATE", "ITINERARY_NUMBER", "MARKET_PK", "PROFILE_PK", "BEGIN_DATE", "END_DATE", "CITY_NAME", "CRUISE_NUMBER", "LOCATION_CODE", "LOCATION_NAME", "ALT_PHONE") AS 
  select prcl.profile_calendar_pk,
        prcl.profile_calendar_date profile_calendar_date_char,
        prcl.profile_calendar_date,
        ---prcl.profile_pk,
        prcl.act_food_cpp,
        prcl.act_bar_cpp,
        (nvl(prcl.act_adult_count, 0) + nvl(prcl.act_children_count, 0)) act_passenger_count,
        prcl.act_crew_count,
        prcl.act_officer_count,
        prcl.act_concess_casino_count,
        prcl.act_concess_other_count,
        prcl.act_total_count,
        prcl.location_id,
        --prcl.profile_pk,
        prf.post_inv_scheduled_date,
        itn.itinerary_number,
        city.market_pk,
        prf.profile_pk,
        prf.begin_date,
        prf.end_date,
        city.city_name,
        prf.cruise_number,
        loc.location_code,
        loc.location_name,
        loc.alt_phone
   from t_profile_calendar@ctpcl_shp_ax prcl,
        t_profile@ctpcl_shp_ax          prf,
        t_location@ctpcl_shp_ax         loc,
        t_itinerary@ctpcl_shp_ax        itn,
        t_city@ctpcl_shp_ax             city
  where prcl.location_id = prf.location_id
    and prcl.profile_pk = prf.profile_pk
       ---and prcl.profile_pk = 13312 ---13233
       ---and loc.location_id=141
    and loc.location_id = prf.location_id
    and itn.itinerary_pk = prf.itinerary_pk
    and city.city_pk = itn.embarkation_city_pk/*
    and prf.begin_date <= (select sysdate from dual)*/

;
