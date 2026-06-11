--------------------------------------------------------
--  DDL for Package SHEX_UPDATE_VOYAGE_PAX_SS_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_UPDATE_VOYAGE_PAX_SS_PKG" IS
  PROCEDURE update_using_temp_tab(i_voyage_no       shex_voyage.voyage_no%TYPE,
                                  i_days_to_include NUMBER);

  PROCEDURE refresh_shex_pax_list_mv ;
  PROCEDURE sync_curr_next_voyage_with_ss(i_daystoinclude NUMBER);
  PROCEDURE update_pax_by_cabin(p_voyage IN shex_pax_list.voyage%TYPE,
                                p_cabin  IN shex_pax_list.cabin%TYPE);
  PROCEDURE update_pax(p_voyage     IN shex_pax_list.voyage%TYPE,
                       p_booking_no IN shex_pax_list.booking_no%TYPE);
  PROCEDURE update_pax_status_adv_booking;
  FUNCTION is_dblink_ok(p_dblink_name IN VARCHAR2) RETURN NUMBER; --- 01/14/2014 rnp being called from page 133
  FUNCTION get_curr_active_voy_to_update(
    i_shex_curr_voy IN shex_voyage.voyage_no%TYPE
) RETURN shex_voyage.voyage_no%TYPE;
END shex_update_voyage_pax_ss_pkg;

/
