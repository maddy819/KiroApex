--------------------------------------------------------
--  DDL for Package SHEX_PAX_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_PAX_PKG" AS

  /*****************************************************************************
    Author : Patrick Bélanger, Insum Solutions
    Date : 08/19/2014
    Description : Package with every generic functions related to passengers.
  *****************************************************************************/

  function is_pax_active(
    p_voyage_no in shex_pax_list.voyage%type,
    p_booking_no in shex_pax_list.booking_no%type )
  return boolean;

END SHEX_PAX_PKG;

/
