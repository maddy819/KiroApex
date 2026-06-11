--------------------------------------------------------
--  DDL for Package SHEX_RESERVATION_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_RESERVATION_PKG" is

  FUNCTION with_avail_conflict (p_sales_pk in number) return varchar2;
  FUNCTION preres_voyage_list(p_voyage in varchar2,p_disembark_date in varchar2) RETURN number;
  FUNCTION get_next_voyage(/*p_voyage in varchar2, */p_disembark_date in date) RETURN varchar2;
  FUNCTION get_booking_status (p_sales_pk in shex_tour_sales_hdr.sales_pk%type) return varchar2;
  FUNCTION get_tour_netprice(p_sales_pk in shex_tour_sales_hdr.sales_pk%type) return number;
  FUNCTION available_slot(p_voyage in varchar2, p_tour_dtl_pk in number) return number;
  FUNCTION has_time_conflict(p_tour_dtl_pk in number,p_booking_no  in varchar2) return varchar2;
  FUNCTION get_passenger_status (p_voyage in varchar2, p_booking_no in varchar2) return varchar2;
  PROCEDURE tour_with_time_conflict(p_tour_dtl_pk in number,p_booking_no  in varchar2,
                                    p_sales_pk out number,p_tour_subcode out varchar2);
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
                              p_rej out varchar2);
  PROCEDURE change_to_cancel_reservation;
  PROCEDURE change_to_book_reservation;
  PROCEDURE post_reservation(p_voyage in varchar2, p_option in varchar2);
  PROCEDURE manage_alternate_tour(p_voyage in varchar2,p_tour_dtl_pk in number, p_charged_to in varchar2);
  PROCEDURE check_alternate_tour(p_voyage in varchar2, p_tour_dtl_pk in number, p_charged_to in varchar2);
  PROCEDURE preselect_transactions (p_voyage in varchar2,p_disembark_date in date);
  PROCEDURE manage_waitlist(p_voyage in varchar2, p_sales_pk in number, p_tour_dtl_pk in number, p_charged_to in varchar2);


end SHEX_RESERVATION_PKG;

/
