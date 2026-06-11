--------------------------------------------------------
--  DDL for View TEMP_SHEX_PORTS_LIST_V
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."TEMP_SHEX_PORTS_LIST_V" ("VOYAGENUMBER", "EMBARKDATE", "DISEMBARKDATE", "IS_CURRENT_VOYAGE", "SHIPCODE", "CRUISE_LENGTH_IN_DAYS", "VOYAGE_ITINERARY_TYPE", "EMBARK_PORT", "DISEMBARK_PORT", "UPD_STATUS", "UPD_TIMESTAMP", "SHIP_CODE", "VOYAGE_NO", "VOYAGEDAY", "VOYAGEINPORTCODE", "VOYAGEINPORTNAME", "ARRIVAL_DATE_TIME", "ARRIVAL_DAY", "DEPARTUREDATETIME", "DEPARTUREDAY", "VOYAGEDAYDATE", "VI_UPD_STATUS", "VI_UPD_TIMESTAMP") AS 
  select v.voyage_no voyagenumber,
       v.embark_date embarkdate,
       v.disembark_date disembarkdate,
       v.is_current_voyage,
       v.ship_code shipcode,
       v.cruise_length_in_days,
       v.voyage_itinerary_type,
       v.embark_port,
       v.disembark_port,
       v.upd_status,
       v.upd_timestamp,
       vi.ship_code,
       vi.voyage_no,
       vi.voyage_day voyageday,
       vi.voyage_in_port_code voyageinportcode,
       vi.voyage_in_port_name voyageinportname,
       vi.arrival_date_time,
       vi.arrival_day,
       vi.departure_date_time departuredatetime,
       vi.departure_day departureday,
       vi.voyage_day_date voyagedaydate,
       vi.upd_status vi_upd_status,
       vi.upd_timestamp vi_upd_timestamp
  from TEMP_voyage v,
       TEmp_voyage_itinerary vi
 where v.voyage_no = vi.voyage_no
   and v.ship_code = vi.ship_code

;
