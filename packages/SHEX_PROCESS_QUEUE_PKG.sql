--------------------------------------------------------
--  DDL for Package SHEX_PROCESS_QUEUE_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_PROCESS_QUEUE_PKG" is

  --- rnp 04/27/2016 declare default value of batch_status_code/batch_msg
  l_soldout    shex_booking_queue.batch_status_code%type default '1010';
  l_soldoutMsg shex_booking_queue.batch_msg%type default 'Sold Out';
  l_timeConf    shex_booking_queue.batch_status_code%type default '1012';--061118 LC
  l_timeConfMsg shex_booking_queue.batch_msg%type default 'Time Conflict'; --061118 LC
  l_dupReservation    shex_booking_queue.batch_status_code%type default '1011';--061118 LC
  l_dupReservationMsg shex_booking_queue.batch_msg%type default 'Duplicate Reservation in Queue'; --061118 LC
  l_unknownError      shex_booking_queue.batch_status_code%type default '1030';--061118 LC
  l_unknownErrorMsg shex_booking_queue.batch_msg%type default 'UNKNOWN ERROR'; --061118 LC

  FUNCTION get_batchno return number;

  PROCEDURE restart_job; --- rnp 8/24/2016

  PROCEDURE enable_job; --- rnp 8/24/2016

  PROCEDURE process_queue;
  --061218 LC:
  function QUEUE_BATCH_CONFLICT_CHECK(l_tour_dtl_pk          in shex_tourmstr_dtl.tour_dtl_pk%type,
                                          l_VOYAGE_NO            in shex_voyage.voyage_no%type,
                                          l_PAX1_BOOKING_NO      in shex_pax_list.booking_no%type,
                                          l_PAX2_BOOKING_NO      in shex_pax_list.booking_no%type,
                                          l_PAX3_BOOKING_NO      in shex_pax_list.booking_no%type,
                                          l_PAX4_BOOKING_NO      in shex_pax_list.booking_no%type) return number;

end SHEX_PROCESS_QUEUE_PKG;

/
