--------------------------------------------------------
--  DDL for Package SHEX_GET_SS_DATA_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_GET_SS_DATA_PKG" is

  FUNCTION get_record_cnt(p_ship_code in varchar2, p_voyage in varchar2, p_table in varchar2) return number;
  FUNCTION get_booking_no(p_voyage in varchar2, p_booking_no in varchar2) RETURN varchar2;
  FUNCTION is_dblink_ok(p_dblink_name in varchar2) return number;
  FUNCTION get_current_voyage return varchar2;  --- using dblink
  FUNCTION get_ws_current_voyage return varchar2; --- using web service
  FUNCTION get_eoc_status RETURN varchar2; -- 8/15 rnp get eoc_status
  FUNCTION get_current_embarkdate RETURN date; --- 8/15 rnp get current voyage embarkation date

  PROCEDURE check_update_insert_ss_pax(p_voyage in varchar2);
  PROCEDURE get_ws_curr_future_voy;
  PROCEDURE ws_insert_data(p_ship_code in varchar2, p_voyage in varchar2, p_table in varchar2);
  PROCEDURE ws_update_data(p_ship_code in varchar2,  p_voyage in varchar2, p_table in varchar2);
  PROCEDURE get_ws_voy;
  PROCEDURE get_ws_itineraries;
  PROCEDURE get_ws_officers;
  PROCEDURE get_ws_pax;
  PROCEDURE get_spcl_accnt;
  PROCEDURE dblink_insert_data(p_voyage in varchar2, p_table in varchar2);
  PROCEDURE dblink_update_data(p_voyage in varchar2, p_table in varchar2);
  PROCEDURE update_pax(p_voyage in shex_pax_list.voyage%type, p_booking_no in shex_pax_list.booking_no%type);
  PROCEDURE update_saleshdr_bkngno(p_voyage in varchar2);
  PROCEDURE load_ss_pax;
  PROCEDURE load_ss_spclaccnt;
  PROCEDURE load_ss_ofc;
  PROCEDURE load_ss_voy;
  PROCEDURE load_ss_voyitn;
--  PROCEDURE main_upload; -- replaced by SHEX_Update_Voyage_PAX_SS_PKG 8/27/2014
  PROCEDURE shex_cabin_maint;
  PROCEDURE update_pax_by_cabin(p_voyage in shex_pax_list.voyage%type, p_cabin in shex_pax_list.cabin%type);

end SHEX_GET_SS_DATA_PKG;

/
