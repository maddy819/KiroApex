--------------------------------------------------------
--  DDL for Package SHEX_WAITLIST_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_WAITLIST_PKG" is

--- not in use

/*  FUNCTION check_voyage_status(p_voyage in varchar2) RETURN number;
  FUNCTION get_next_voyage(\*p_voyage in varchar2, *\p_disembark_date in date) RETURN varchar2;
  FUNCTION get_passenger_status (p_voyage in varchar2, p_booking_no in varchar2) return varchar2;
  PROCEDURE manage_waitlist(p_voyage in varchar2, p_sales_pk in number, p_tour_dtl_pk in number, p_charged_to in varchar2);
  PROCEDURE preselect_with_conflict(p_voyage in varchar2,p_disembark_date in date);
  PROCEDURE manage_alternate_tour(p_voyage in varchar2,p_tour_dtl_pk in number, p_charged_to in varchar2);
  PROCEDURE check_post_preres(p_voyage in varchar2);
  PROCEDURE check_alternate_tour(p_voyage in varchar2, p_tour_dtl_pk in number, p_charged_to in varchar2);
  PROCEDURE preselect_transactions (p_voyage in varchar2,p_disembark_date in date);
  FUNCTION has_time_conflict(p_tour_dtl_pk in number,p_booking_no  in varchar2) return varchar2;  --- returning Y or N
*/
--- not in use

  FUNCTION has_time_conflict(p_tour_dtl_pk in number, p_booking_no in varchar2) return varchar2; -- --- 03/23/2015 rnp  returning null, 1 tour subcode or multiple tour subcode
  FUNCTION tour_with_time_conflict(p_voyage in varchar2, p_tour_dtl_pk in number,  p_booking_no  in varchar2) return varchar2;  --- returning tour_subcode
  FUNCTION tour_with_time_conflict_2(p_voyage in varchar2, p_tour_dtl_pk in number,  p_booking_no  in varchar2) return varchar2; --- returning sales_pk
  FUNCTION with_avail_conflict (p_sales_pk in number) return varchar2;
  FUNCTION get_booking_status (p_sales_pk in shex_tour_sales_hdr.sales_pk%type) return varchar2;
  FUNCTION get_tour_netprice(p_sales_pk in shex_tour_sales_hdr.sales_pk%type) return number;
  FUNCTION get_tour_dtl_pk(p_sales_pk in shex_tour_sales_hdr.sales_pk%type) return number;  --- 10/08/2014 rnp
  FUNCTION selected_more_than_one_tour(p_collection_name in varchar2) return boolean; --- 10/08/2014 rnp
  FUNCTION has_conflict_except_old_tour(p_old_tour_dtl_pk in number, p_new_tour_dtl_pk in number,p_booking_no  in varchar2) return varchar2;  --- 10/08/2014 rnp returning Y or N
  FUNCTION display_tour_transfer_verbiage(p_voyage in shex_tourmstr_dtl.voyage_no%type, p_collection_name varchar2) return varchar2; --- 10/08/2014 rnp
  FUNCTION preres_voyage_list(p_voyage in varchar2,p_disembark_date in varchar2) RETURN number;
  FUNCTION exists_in_the_collection(p_pax_booking_no in varchar2, p_tour_subcode in varchar2) RETURN varchar2; --- 03/23/2015 rnp

  PROCEDURE display_pax_with_tour_conflict(p_voyage in varchar2); --- 03/23/2015 rnp
  PROCEDURE tour_with_time_conflict(p_voyage in varchar2, p_tour_dtl_pk in number,p_booking_no  in varchar2,
                                    p_sales_pk out number,p_tour_subcode out varchar2);  --- returning sales_pk and tur_subcode
  PROCEDURE avail_summary(p_voyage        in varchar2,
                          p_sel_port      in varchar2,
                          p_sel_tour      in varchar2,
                          p_sel_ts        in varchar2,
                          p_sel_status    in varchar2,
                          p_custom_search in varchar2,
                          p_avail         out varchar2,
                          p_not_avail     out varchar2,
                          p_all           out varchar2);
  PROCEDURE summary_of_selected_res;
  PROCEDURE summary_of_sales (p_voyage in varchar2,
                              p_bkng_source in varchar2,
                              p_sel_port in varchar2,
                              p_sel_tour in varchar2,
                              p_sel_ts in varchar2,
                              p_sel_status    in varchar2,
                              p_sel_unposted in varchar2,
                              p_custom_search in varchar2,
                              p_active out varchar2,
                              p_cancel out varchar2,
                              p_wlist out varchar2,
                              p_rej out varchar2,
                              p_trn_source    in varchar2,
                              p_printed in varchar2, --- rnp 10/24/2014
                              p_all out varchar2);   --- rnp 04/06/2015
  PROCEDURE change_to_cancel_reservation;
  PROCEDURE change_to_book_reservation;
  PROCEDURE move_to_diff_departure(p_old_tour_dtl_pk in shex_tour_sales_hdr.tour_dtl_pk%type,
                                   p_new_tour_dtl_pk in shex_tour_sales_hdr.tour_dtl_pk%type);
                                   /*02/11/2016 LC */
  FUNCTION has_age_conflict (p_voyage in varchar2,p_tour_dtl_pk in number, p_booking_no in varchar2) return varchar2;
  FUNCTION Payer_min_age_conflict (p_voyage in varchar2, p_tour_dtl_pk in number,p_booking_no in varchar2)
  return varchar2;
  FUNCTION Payer_min_age_conflict2 (p_voyage in varchar2, p_booking_no in varchar2)
  return varchar2;

end SHEX_WAITLIST_PKG;

/
