--------------------------------------------------------
--  DDL for Package SHEX_UTIL_NXT_RES_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_UTIL_NXT_RES_PKG" AS

  function get_tour_avail(p_tour_dtl_pk in number )
    return number;

  function has_time_conflict(p_tour_dtl_pk               in number,
                             p_booking_no                in varchar2)
    return varchar2;


  FUNCTION get_tour_booked(p_tour_dtl_pk in number) return number;

  function get_tour_waitlist(p_tour_dtl_pk in number) return number;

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

END SHEX_UTIL_NXT_RES_PKG;

/
