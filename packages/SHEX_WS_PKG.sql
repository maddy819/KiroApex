--------------------------------------------------------
--  DDL for Package SHEX_WS_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_WS_PKG" AS

  /*******************************************************************************
    Author : Patrick Bélanger, Insum Solutions
    Date : 01/20/2014
    Description : Package to call shipstar web services.
    2014.09.25 rnp Release 1.5.5 b 09252014 Updated post_sales_charges procedure - log error in the shex_error_log table when post_resp_code !=0
    2014.09.29 rnp Release 1.5.7 d 09302014 Created new fnc called posted_to_ss_count to avoid double posting to shipstar
    2014.11.07 rnp Release 1.9.3 d 11072014 New parameter (voyage no) added to posted_to_ss_count procedure
                                            New condition added when SS post record is 0 - only check SS if ALOW_POSTING is set to "YES"
    2016.02.04 rnp Release 4.0.0 b 02042016 updated post_charge procedure to handle on board credit for BPG (both charge and reversal entry)
    2020.05.04 rnp Release x.x.x b 05042020 added feature to apply tpc (all lines marked by 5/4/2020)
    2020.06.08 rnp updated get_pax_type fnc (adding p_ssws_accnt_type)
  *******************************************************************************/

  -- Package name for logger scope prefix
--  gc_scope_prefix constant varchar2(31) := lower($$PLSQL_UNIT) || '.';

  --- rnp 04/27/2016 declare default value of batch_status_code/batch_msg
  l_accepted          shex_booking_queue.batch_status_code%type default '0';
  l_acceptedMsg       shex_booking_queue.batch_msg%type default 'Accepted';
  l_unknownerr        shex_booking_queue.batch_status_code%type default '1030';
  l_unknownerrMsg     shex_booking_queue.batch_msg%type default 'Unknown Error';

  PROCEDURE set_current_voyage;
  PROCEDURE get_current_future_voy;
  PROCEDURE get_current_pax;
  PROCEDURE get_future_pax;
  PROCEDURE get_current_officers;
  PROCEDURE get_spcl_accnt;

  PROCEDURE get_passenger_list;
  PROCEDURE get_next_passenger_list(p_voyage in varchar2);

  FUNCTION get_passenger_status (p_booking_no in shex_pax_list.booking_no%type)
    RETURN shex_pax_list.pax_status%type;

  FUNCTION get_officer_status (p_account_no in shex_ofc_list.account_no%type)
  RETURN shex_ofc_list.ofc_status%type;

  FUNCTION posted_to_ss_count (p_voyage shex_voyage.voyage_no%type,
                               p_sales_dtl_pk shex_tour_sales_dtl.sales_dtl_pk%type) RETURN number;

  PROCEDURE update_post_response (p_sales_pk in shex_tour_sales_hdr.sales_pk%type,
                                 r_resp_code in shex_tour_sales_dtl.post_resp_code%type,
                                 r_resp_msg in shex_tour_sales_dtl.post_resp_msg%type) ;

  PROCEDURE post_charge (p_sales_dtl_pk in shex_tour_sales_dtl.sales_dtl_pk%type,
                         r_resp_code OUT shex_tour_sales_dtl.post_resp_code%type,
                         r_resp_msg OUT shex_tour_sales_dtl.post_resp_msg%type,
                         p_booking_source in varchar2 default null,  --- rnp 4/27/2016
                         p_queue_pk in shex_booking_queue.queue_pk%type default null) ;  --- rnp 4/27/2016

  --01/28/15 htf, add procedure to look for duplicate postings in SS
  PROCEDURE check_posted_to_ss_count(p_minutes_back in number);

  PROCEDURE get_all_voyages;

  PROCEDURE get_all_itineraries;

  PROCEDURE get_voyage_list;

  PROCEDURE get_pax_list_by_cabin(p_cabin in varchar2);

  PROCEDURE get_people_onboard;

  -- PROCEDURE post_charge (p_sales_dtl_pk in shex_tour_sales_dtl.sales_dtl_pk%type);

  PROCEDURE post_sales_charges (p_sales_pk in shex_tour_sales_hdr.sales_pk%type,
                         p_booking_source in varchar2 default null,  --- rnp 04/27/2016
                         p_queue_pk in shex_booking_queue.queue_pk%type default null); --- rnp 04/27/2016

  PROCEDURE get_pax_count (p_count out number);

  PROCEDURE get_port_list(p_voyage in varchar2);

  PROCEDURE get_port_prev_voy(p_voyage in varchar2);

  PROCEDURE update_passenger (p_booking_no in shex_pax_list.booking_no%type);

END SHEX_WS_PKG;

/
