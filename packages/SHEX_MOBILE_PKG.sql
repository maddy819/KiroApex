--------------------------------------------------------
--  DDL for Package SHEX_MOBILE_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_MOBILE_PKG" AS

/*******************************************************************************
  Description : Util package for JQuery mobile app 111
  Author : Patrick Bélanger, Insum Solutions
  Date : 02/03/2015

  Updates :
     rnp 04/27/2016 book_from_cart - prep data from the collection and have it ready to be inserted into the Q table
                    put_into_queue - procedure inserting all reservations into a queuing table
*******************************************************************************/
  function get_pax_name(pVoyage in VARCHAR2, pBookingNo in VARCHAR2) return VARCHAR2; --- rnp 7/15/2016

  function is_tour_in_cart (
    p_tour_dtl_pk in shex_tourmstr_dtl.tour_dtl_pk%type
  ) return varchar2;

  procedure add_tour (
    p_voyage_no in shex_voyage.voyage_no%type,
    p_tour_dtl_pk in shex_tourmstr_dtl.tour_dtl_pk%type
  );

  procedure remove_tour (
    p_tour_dtl_pk in shex_tourmstr_dtl.tour_dtl_pk%type
  );

  procedure add_cabin (
    p_voyage_no in shex_pax_list.voyage%type,
    p_cabin in shex_pax_list.cabin%type
  );

  procedure add_passenger (
    p_voyage_no in shex_pax_list.voyage%type,
    p_booking_no in shex_pax_list.booking_no%type
  );

  function get_price (
    p_voyage_no in shex_tourmstr_dtl.voyage_no%type,
    p_tour_dtl_pk in shex_tourmstr_dtl.tour_dtl_pk%type,
    p_booking_no in shex_pax_list.booking_no%type
  ) return number;

  function get_ticket_type (
    p_voyage_no in shex_tourmstr_dtl.voyage_no%type,
    p_tour_dtl_pk in shex_tourmstr_dtl.tour_dtl_pk%type,
    p_booking_no in shex_pax_list.booking_no%type
  ) return varchar2;

  procedure clear_cart;

  function is_cabin_booked (
    p_voyage_no in shex_tourmstr_dtl.voyage_no%type,
    p_tour_dtl_pk in shex_tourmstr_dtl.tour_dtl_pk%type
  ) return varchar2;

  function is_cabin_partially_booked (
    p_voyage_no in shex_tourmstr_dtl.voyage_no%type,
    p_tour_dtl_pk in shex_tourmstr_dtl.tour_dtl_pk%type
  ) return varchar2;

  procedure book_from_cart (
    p_voyage_no in shex_voyage.voyage_no%type,
    p_booking_no in shex_pax_list.booking_no%type,
    p_confirm_code out shex_booking_queue.confirmation_code%type
  );

  function has_time_conflict (
    p_voyage_no in shex_voyage.voyage_no%type,
    p_tour_dtl_pk in shex_tourmstr_dtl.tour_dtl_pk%type,
    p_booking_no in shex_pax_list.booking_no%type
  ) return varchar2;

  function has_time_conflict_coll (
    p_voyage_no in shex_voyage.voyage_no%type,
    p_tour_dtl_pk in shex_tourmstr_dtl.tour_dtl_pk%type,
    p_booking_no in shex_pax_list.booking_no%type
  ) return varchar2;


   function has_duplicate_in_queue (
    p_voyage_no in shex_voyage.voyage_no%type,
    p_tour_dtl_pk in shex_tourmstr_dtl.tour_dtl_pk%type,
    p_booking_no in shex_pax_list.booking_no%type
  ) return varchar2;

  function has_cabin_time_conflict (
    p_tour_dtl_pk in shex_tourmstr_dtl.tour_dtl_pk%type
  ) return varchar2;

  function get_cart_label (
    p_seq_id in number
  ) return varchar2;

  function get_cart_state (
    p_seq_id in number
  ) return varchar2;

  function has_no_avail (
    p_tour_dtl_pk in shex_tourmstr_dtl.tour_dtl_pk%type
  ) return varchar2;

  function get_tour_avail (
    p_tour_dtl_pk in number
  ) return number;

  function validate_new_bookings
  return varchar2;

  function validate_tour (
    p_tour_dtl_pk in number
  ) return varchar2;

  function tour_info (p_tour_dtl_pk NUMBER, p_tour_hdr_pk NUMBER)
  RETURN varchar2;

  function liste_pax_booking ( p_tour_dtl_pk NUMBER, p_booking_no VARCHAR2, p_voyage_no VARCHAR2)
  RETURN varchar2;

  function cart_button_html (p_cart_tour_pk NUMBER, p_tour_dtl_pk NUMBER, p_tour_date DATE)
  RETURN varchar2;

  function cart_tour_info (p_tour_sht_desc VARCHAR2, p_tour_date VARCHAR2, p_portname VARCHAR2, p_tour_subcode VARCHAR2, p_depart_time VARCHAR2, p_return_time VARCHAR2)
  RETURN varchar2;

  function cart_liste_pax_book ( p_tour_dtl_pk NUMBER, p_voyage_no VARCHAR2, p_curr_pax_child_sp NUMBER, p_curr_pax_adult_sp NUMBER)
  RETURN varchar2;
/*
  function is_prod_in_cart (
    p_product_pk in prod_details.product_pk%type
  ) return varchar2;

 procedure remove_product (
    p_product_pk in prod_details.product_pk%type
  );

  procedure add_product (
    p_voyage_no in shex_voyage.voyage_no%type,
    p_product_pk in prod_details.product_pk%type
  );*/

  procedure put_into_queue (p_voyage_no in shex_voyage.voyage_no%type,
                            p_tour_dtl_pk in shex_tourmstr_dtl.tour_dtl_pk%type,
                            p_tour_subcode in shex_tourmstr_dtl.tour_subcode%type,
                            p_tik_cnt in number,
                            p_pax_booking_no in shex_pax_list.booking_no%type,
                            p_payer_booking_no in shex_pax_list.booking_no%type,
                            p_pax_status in shex_pax_list.pax_status%type,
                            p_pax_type in varchar2,
                            p_tik_type in shex_tour_sales_hdr.ticket_type%type,
                            p_sale_price in shex_tour_sales_hdr.sale_price%type,
                            p_batch_no in shex_booking_queue.batch_no%type,
                            p_batch_status in out shex_booking_queue.batch_status_code%type,
                            p_batch_msg in out shex_booking_queue.batch_msg%type,
                            p_source in shex_booking_queue.source%type,
                            p_priority in shex_booking_queue.priority%type,
                            p_confirm_code out shex_booking_queue.confirmation_code%type,
                            p_device in shex_booking_queue.device%type default null
    );

END SHEX_MOBILE_PKG;

/
