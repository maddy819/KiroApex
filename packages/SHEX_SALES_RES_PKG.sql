--------------------------------------------------------
--  DDL for Package SHEX_SALES_RES_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_SALES_RES_PKG" AS

  procedure add_reservation (
    p_tour_dtl_pk in shex_res_tickets.tour_dtl_pk%type
  );

  procedure remove_reservations (
    p_tour_dtl_pk in shex_res_tickets.tour_dtl_pk%type
  );

  procedure clear_reservations;

  procedure extend_reservations;

  function get_tour_res_count (
    p_tour_dtl_pk in shex_res_tickets.tour_dtl_pk%type,
    p_apex_session_id in shex_res.apex_session_id%type default null
  ) return number;

  procedure set_reservations;

END SHEX_SALES_RES_PKG;

/
