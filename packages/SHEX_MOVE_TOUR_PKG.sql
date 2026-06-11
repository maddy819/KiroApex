--------------------------------------------------------
--  DDL for Package SHEX_MOVE_TOUR_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_MOVE_TOUR_PKG" is

  FUNCTION has_time_conflict(p_tour_dtl_pk in number,p_booking_no  in varchar2) return varchar2;  --- returning Y or N
  FUNCTION tour_with_time_conflict(p_voyage in varchar2, p_tour_dtl_pk in number,  p_booking_no  in varchar2) return varchar2;  --- returning tour_subcode
  FUNCTION tour_with_time_conflict_2(p_voyage in varchar2, p_tour_dtl_pk in number,  p_booking_no  in varchar2) return varchar2; --- returning sales_pk
  FUNCTION with_avail_conflict (p_sales_pk in number) return varchar2;
  FUNCTION get_booking_status (p_sales_pk in shex_tour_sales_hdr.sales_pk%type) return varchar2;
  FUNCTION get_tour_netprice(p_sales_pk in shex_tour_sales_hdr.sales_pk%type) return number;
  FUNCTION get_tour_dtl_pk(p_sales_pk in shex_tour_sales_hdr.sales_pk%type) return number;  --- 10/08/2014 rnp
  FUNCTION selected_more_than_one_tour(p_collection_name in varchar2) return boolean; --- 10/08/2014 rnp
  FUNCTION has_conflict_except_old_tour(p_old_tour_dtl_pk in number, p_new_tour_dtl_pk in number,p_booking_no  in varchar2) return varchar2;  --- returning Y or N 10/08/2014 rnp
  FUNCTION display_tour_transfer_verbiage(p_voyage in shex_tourmstr_dtl.voyage_no%type, p_collection_name varchar2) return varchar2; --- 10/08/2014 rnp
  FUNCTION preres_voyage_list(p_voyage in varchar2,p_disembark_date in varchar2) RETURN number;

  PROCEDURE tour_with_time_conflict(p_voyage in varchar2, p_tour_dtl_pk in number,p_booking_no  in varchar2,
                                    p_sales_pk out number,p_tour_subcode out varchar2);  --- returning sales_pk and tur_subcode
  PROCEDURE check_alternate_tour(p_voyage in varchar2, p_tour_dtl_pk in number, p_charged_to in varchar2);
  PROCEDURE preselect_transactions (p_voyage in varchar2,p_disembark_date in date);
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
                              p_rej out varchar2);
  PROCEDURE change_to_cancel_reservation;
  PROCEDURE change_to_book_reservation;
  PROCEDURE move_to_diff_tour(p_old_tour_dtl_pk in shex_tour_sales_hdr.tour_dtl_pk%type,
                                   p_new_tour_dtl_pk in shex_tour_sales_hdr.tour_dtl_pk%type, --- 10/08/2014 rnp
                                   p_old_tour_hdr_pk in shex_tourmstr_hdr.tour_hdr_pk%type, --- 10/23/2014 rnp
                                   p_new_tour_hdr_pk in shex_tourmstr_hdr.tour_hdr_pk%type,
                                   p_adult_reg_price in shex_tourmstr_dtl.curr_pax_adult_sp%type,
                                   p_child_reg_price in shex_tourmstr_dtl.curr_pax_child_sp%type,
                                   p_adult_empl_price in shex_tourmstr_dtl.emp_adult_sp%type,
                                   p_child_empl_price in shex_tourmstr_dtl.emp_child_sp%type);

end SHEX_MOVE_TOUR_PKG;

/
