--------------------------------------------------------
--  DDL for Package SHEX_UTIL_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_UTIL_PKG" AS

  /*******************************************************************************
    Author : Patrick Bélanger, Insum Solutions
    Date : 01/20/2014
    Description : Package to manage the booking screen.
    11/19/2014 Release 1.9.9 d Check time conflict against non All Day Tour
                               Updated get_pax_type procedure by removing Officer Status of "A" from the 1st condition
                                   (if upper(p_status) in ('E','C') then)
    12/18/2014 rnp Release 2.0.19 b Created new function (get_tik_verbiage) to display tik verbiage as a tool tip on Page 30 when
                                    creating/viewing booking and on confirmation report region
    01/15/2015 rnp Release 2.0.27 b Added new parameter (loyalty level) to get_pax_type fnc
                                    No conflict validation for $TEMP-1  account
    07/07/2015 rnp/pb Release 3.5.1 b Introduced Promotions/Discounts on Xplore

    03/09/2016 rnp Release 4.0.1 b if payer is $SE-1/$TEMP-1 and is complimentary ticket (p30_comptik is checked), set sale price to 0, otherwise, use original sale price
                                    set P30_TICKET_TYPE_1 to T (“Ticket Only”) for complimentary ticket
    05/04/2020 rnp Release x.x.x b updated various procedures to manage application of TPC (all lines marked by 5/4/2020)

    06/08/2020 rnp updated get_pax_type fnc (adding p_ssws_accnt_type)

    Author : Patrick Bélanger, Insum Solutions
    Date : 01/12/2015
    Description : Removed wlist_count and x_wlist_count as they are obsolete.
  *******************************************************************************/

  TYPE status IS RECORD(
    isbooked     VARCHAR2(1) := 'B',
    isreserved   VARCHAR2(1) := 'R',
    isprinted    VARCHAR2(1) := 'P',
    isvoided     VARCHAR2(1) := 'V',
    iscancelled  VARCHAR2(1) := 'C',
    iswaitlisted VARCHAR2(1) := 'W'); --- 7/31 rnp valid booking status code

  --- rnp 08/14/2021 check if ninety k account - only for current voyage
  FUNCTION isNinetyKaccount(
    p_booking_no in shex_pax_list.booking_no%type) return varchar2;

  function get_pax_type(p_status      shex_pax_list_v.status%type,
                        p_pax_type    shex_pax_list_v.pax_type%type,
                        p_ticket_type varchar2,
                        p_loyaltylevel shex_pax_list_v.loyaltylevel%type,
                        p_ssws_accnt_type shex_pax_list_v.ssws_accnt_type%type default null) return varchar2;

  function get_ticket_verbiage_status(p_voyage       shex_tickets.voyage%type,
                                      p_tour_subcode shex_tickets.tour_subcode%type)
    return varchar2;

  /*09192014 LC*/
  function get_tour_meet_info(p_voyage       shex_tickets.voyage%type,
                              p_tour_subcode shex_tickets.tour_subcode%type)
    return varchar2;
/*end 09192014 LC*/
  function has_time_conflict(p_tour_dtl_pk               in number,
                             p_booking_no                in varchar2,
                             p_include_new_cancellations in varchar2 default 'N')
    return varchar2;

  /*
  function has_time_conflict_2 (p_tour_date in date,
                              p_booking_no in varchar2)
  return varchar2;
  */

  function has_avail_conflict(p_tour_dtl_pk in number,
                              p_booking_no  in varchar2) return varchar2;


  function has_age_conflict(p_tour_dtl_pk in number,
                            p_booking_no  in varchar2) return varchar2;

  function get_tour_avail(p_tour_dtl_pk in number) return number;
  /*09182014 LC*/
  FUNCTION get_tour_booked(p_tour_dtl_pk in number) return number;

  function get_tour_waitlist(p_tour_dtl_pk in number) return number;

  function get_low_priced_tour(p_voyage        in varchar2,
                               p_tour_dtl_pk   in number,
                               p_per_bkng_disc in varchar2) return varchar2;

  function get_high_priced_tour(p_voyage        in varchar2,
                                p_tour_dtl_pk   in number,
                                p_per_bkng_disc in varchar2) return varchar2;

  function get_last_tour(p_voyage        in varchar2,
                         p_tour_dtl_pk   in number,
                         p_per_bkng_disc in varchar2) return varchar2;

  function check_volume_rule(p_voyage           in varchar2,
                             p_booking_no       in varchar2,
                             p_vol_disc         in number,
                             p_per_bkng_disc    in varchar2,
                             p_new_booked_count in number,
                             p_pricing_hdr_pk   in number) return varchar2;

  function check_port_rule(p_voyage in varchar2, p_tour_dtl_pk in number)
    return varchar2;

  function check_tour_rule(p_voyage        in varchar2,
                           p_tour_dtl_pk   in number,
                           p_per_bkng_disc in varchar2) return varchar2;

  procedure ticket_count_without_verbiage(p_voyage         in varchar2,
                                          p_tour_type      in varchar2,
                                          p_sel_port       in varchar2,
                                          p_sel_tour       in varchar2,
                                          p_sel_ts         in varchar2,
                                          p_sel_vendor     in varchar2,
                                          p_custom_search  in varchar2,
                                          p_tik_cnt        out varchar2,
                                          p_use_sel_vendor in varchar2 default 'Y');

  procedure ticket_count_with_verbiage(p_voyage         in varchar2,
                                       p_tour_type      in varchar2,
                                       p_sel_port       in varchar2,
                                       p_sel_tour       in varchar2,
                                       p_sel_ts         in varchar2,
                                       p_sel_vendor     in varchar2,
                                       p_custom_search  in varchar2,
                                       p_tik_cnt        out varchar2,
                                       p_use_sel_vendor in varchar2 default 'Y');

  procedure init_collections;

  procedure clear_collections;

  procedure reset_booking_page;

  procedure add_group(p_group in varchar2);

  --procedure add_cabin (p_cabin in varchar2, p_paxtype in varchar2, p_booking_no in varchar2);
  procedure add_cabin(p_cabin in varchar2);

  procedure add_passenger(p_booking_no in varchar2);

  procedure add_tour(p_tour_dtl_pk             in number,
                     p_allow_duplicate_booking in boolean default true);

  procedure update_total_amount;

  procedure transfer_count;

  /*
  procedure wlist_count;

  procedure x_wlist_count;
  */

  PROCEDURE create_multiple_tours(p_voyage      in varchar2,
                                  p_current_voy in varchar2);

  PROCEDURE create_multiple_tikverb(p_voyage      in varchar2,
                                    p_current_voy in varchar2);

  PROCEDURE check_discount_eligibility(p_voyage in varchar2);

  procedure apply_disc_on_booked_tour(p_disctype       in varchar2,
                                      p_voyage         in varchar2,
                                      p_booking_no     in varchar2,
                                      p_percent_disc   in number,
                                      p_dollar_disc    in number,
                                      p_pricing_hdr_pk in number);

  PROCEDURE revert_disc_on_booked_tour(p_booking_no in varchar2);

  --FUNCTION checkout_validate_avail RETURN varchar2;

  --FUNCTION checkout_validate_pax_status RETURN varchar2;

  --FUNCTION checkout_validation RETURN varchar2;

  PROCEDURE process_bookings(p_booking_no   in shex_pax_list.booking_no%type,
                             p_trn_source   in varchar2,
                             p_process_type in varchar2/*,
                                                           p_error_msg out varchar2*/);

  FUNCTION validate_process(p_process_type in varchar2) RETURN varchar2;


  FUNCTION show_confirmation RETURN varchar2;

  PROCEDURE set_display_filters;

  PROCEDURE set_printing_options(p_ticket_types in varchar2,
                                 p_printers     in varchar2);

  PROCEDURE create_confirmation_collection;

  FUNCTION get_process_action(p_sales_pk in shex_tour_sales_hdr.sales_pk%type)
    RETURN varchar2;

  FUNCTION get_port_cd(p_voyage in shex_tickets.voyage%type,
                       p_param  in varchar2) RETURN varchar2;

  FUNCTION has_bookings(pVoyage    in shex_voyage.voyage_no%type,
                        pBookingNo in shex_tour_sales_hdr.pax_booking_no%type,
                        pTrnSource in shex_tour_sales_hdr.trn_source%type)
    return VARCHAR2;

  FUNCTION get_tik_verbiage (p_voyage shex_tickets.voyage%type,
                             p_tour_subcode  shex_tickets.tour_subcode%type)
  return varchar2;

  function is_child (
    p_voyage_no in shex_voyage.voyage_no%type,
    p_tour_dtl_pk in shex_tourmstr_dtl.tour_dtl_pk%type,
    p_booking_no  in shex_pax_list.booking_no%type
  ) return varchar2;

  function get_age (
    p_voyage_no in shex_pax_list.voyage%type,
    p_booking_no in shex_pax_list.booking_no%type
  ) return number;

  function get_promo_threshold(p_voyage in varchar2) return number;
  FUNCTION get_promo_scope(p_voyage in varchar2) return varchar2;
  function display_promo_verbiage (p_voyage in varchar2) return number;
  function get_promo_code(p_voyage in varchar2) return varchar2;
  function prompt_for_discount(p_voyage in varchar2, p_payer_bkng_no in varchar2, p_promo_code in varchar2) return varchar2;
  PROCEDURE remove_promo_from_coll;
  PROCEDURE donot_apply_discount (p_voyage in varchar2);

  FUNCTION get_mobile_tour_avail (p_tour_dtl_pk in number)
  return number;
--  PROCEDURE tag_pax_with_promo (p_voyage in varchar2, p_sel_port in varchar2, p_tourcnt_from in number, p_tourcnt_to in number, p_promo_code in varchar2);
END SHEX_UTIL_PKG;

/
