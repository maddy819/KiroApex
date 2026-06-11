--------------------------------------------------------
--  DDL for Procedure GET_VOY_ITINERARIES
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "SBSAPEX"."GET_VOY_ITINERARIES" /*(p_voyage in VARCHAR2,
                                                p_start_date in DATE)*/ IS

    l_url varchar2(100) := get_param('WS_HOST') || 'itineraries';
    l_data_in clob;
    l_data_out clob;
    l_voy_count number;
    l_created_by varchar2(25);
    l_resp_date date;

  BEGIN
    l_data_in := '<?xml version="1.0" encoding="UTF-8" standalone="yes"?>';

    http_request(
      p_url_in => l_url,
      p_data_in => l_data_in,
      p_data_out => l_data_out,
      p_method => 'GET',
      p_wallet_path => get_param('WS_WALLET_PATH'),
      p_wallet_pwd => get_param('WS_WALLET_PWD'),
      p_module_name => 'GET_VOY_ITN'
    );

    select extractValue(xmltype(l_data_out), '/itineraries/count', null)
      into l_voy_count
      from dual;

    --- delete current and future
/*    delete shex_voy_itinerary
     where voyage_day_date >= p_start_date;
*/
    if l_voy_count > 0 then
      insert into shex_voy_itinerary(ship_code,voyage_no,
                                     voyage_in_port_code,voyage_in_port_name,
                                     voyage_day, voyage_day_date,
                                     arrival_date_time, arrival_day,
                                     departure_date_time,departure_day
                                     )
                                     select "shipCode","voyageNumber",
                                            "voyageInPortCode", "voyageInPortName",
                                            "voyageDay",to_date(substr("voyageDayDate", 1, 10), 'YYYY-MM-DD'),
                                            to_date(substr("arrivalDateTime", 1, 10), 'YYYY-MM-DD'),"arrivalDay",
                                            to_date(substr("departureDateTime", 1, 10), 'YYYY-MM-DD'), "departureDay"
                        from xmltable('/itineraries/itinerary'  passing xmltype(l_data_out)
                                      columns "shipCode"    path 'shipCode',
                                              "voyageNumber" path 'voyageNumber',
                                              "voyageInPortCode" path 'voyageInPortCode',
                                              "voyageInPortName" path 'voyageInPortName',
                                              "voyageDay" path 'voyageDay',
                                              "voyageDayDate" path 'voyageDayDate',
                                              "arrivalDateTime" path 'arrivalDateTime',
                                              "arrivalDay" path 'arrivalDay',
                                              "departureDateTime"  path 'departureDateTime',
                                              "departureDay" path 'departureDay'
                                     )
                       where "voyageNumber" not in (select voyage_no from shex_voy_itinerary);
   commit;
  end if;
  END get_voy_itineraries;

/
