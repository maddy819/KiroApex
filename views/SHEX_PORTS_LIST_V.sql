--------------------------------------------------------
--  DDL for View SHEX_PORTS_LIST_V
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."SHEX_PORTS_LIST_V" ("SHIPCODE", "VOYAGENUMBER", "VOYAGEINPORTCODE", "VOYAGEINPORTNAME", "VOYAGEDAY", "VOYAGEDAYDATE", "DEPARTUREDATETIME", "DEPARTUREDAY", "ARRIVAL_DATE_TIME", "ARRIVAL_DAY") AS 
  select ship_code shipCode,
       voyage_no voyageNumber,
       voyage_in_port_code voyageInPortCode,
       voyage_in_port_name voyageInPortName,
       voyage_day voyageDay,
       voyage_day_date voyageDayDate,
       departure_date_time departureDateTime,
       departure_day departureDay,
       arrival_date_time,
       arrival_day
  from shex_voy_itinerary
 where upper(voyage_in_port_name) <> 'AT SEA'
   and voyage_no=v('P0_VOYAGE')
;
