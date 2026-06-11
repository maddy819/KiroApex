--------------------------------------------------------
--  DDL for Package SHEX_BUNDLING_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_BUNDLING_PKG" AS

 /*******************************************************************************
    Author : RNP
    Date : 5/4/2020
    Description : Package to manage application of TPC
 *******************************************************************************/

---- get apply_to (by Cabin or by Guest) from promo profile table
FUNCTION f_getPromoApplyTo(p_promo_code in varchar2)
   RETURN VARCHAR2;

---- check if with tpc
FUNCTION promoCreditApplied(p_voyage in shex_tour_sales_hdr.voyage_no%type
                           ,p_booking_no in shex_tour_sales_hdr.pax_booking_no%type)
  RETURN NUMBER;

---- get current promotion
FUNCTION f_getCurrPromo(p_ship_code      IN shex_voyage.ship_code%type
                       ,p_voyage         IN shex_voyage.voyage_no%type)
    RETURN VARCHAR2;

---- get sales_pk from shex_tour_sales_hdr in order to update tpc columns
---- only call this fnc when applying tpc before the start of the voyage
FUNCTION f_getSalesPk(p_ship           IN shex_voyage.ship_code%type
                     ,p_voyage         IN shex_voyage.voyage_no%type
                     ,p_participant_id     IN shex_tour_sales_hdr.pax_booking_no%type
                     ,p_tour_subcode   IN shex_tourmstr_dtl.tour_subcode%type)
   RETURN NUMBER;

---- check if payer's booking no exists in the pax table
FUNCTION f_checkBookingNo(p_ship_code      IN shex_voyage.ship_code%type
                         ,p_voyage         IN shex_voyage.voyage_no%type
                         ,p_payer_id        IN tpc_promo_credit_details.Payer_Id%type)
   RETURN VARCHAR2;

--- cancel TPC if no longer eligible - called from shex_sales_pkg.apply_cancellation
--- include onboard booking
PROCEDURE cancelTPC (p_voyage in shex_tour_sales_hdr.voyage_no%type
                    ,p_booking_no in shex_tour_sales_hdr.pax_booking_no%type
                    ,p_sales_pk in shex_tour_sales_hdr.sales_pk%type
                    ,p_canc_reason in shex_tour_sales_dtl.reason%type);

--- update process status column of tpc_promo_credit_details
PROCEDURE updProcessStatus(p_tpc_pk IN tpc_promo_credit_details.tpc_pk%type
                          ,p_status IN tpc_promo_credit_details.process_status%type);

--- apply tpc by participant by tour -  called from corporate process
PROCEDURE applyTPC(p_ship_code      IN shex_voyage.ship_code%type
                  ,p_voyage         IN shex_voyage.voyage_no%type);

--- apply tpc onboard -   called from Xplore page 24
PROCEDURE applyTPConBoard(p_ship_code      IN shex_voyage.ship_code%type
                         ,p_voyage         IN shex_voyage.voyage_no%type
                         ,p_booking_no     IN shex_pax_list.booking_no%type
                         ,p_promo_code     IN shex_tour_sales_hdr.promo_code%type
                         ,p_incl_onbrd     IN varchar2 default null);

--- apply tpc onboard -   called from Xplore page 30
PROCEDURE manualapplyTPConBoard(p_ship_code      IN shex_voyage.ship_code%type
                         ,p_voyage         IN shex_voyage.voyage_no%type
                         ,p_booking_no     IN shex_pax_list.booking_no%type
                         ,p_promo_code     IN shex_tour_sales_hdr.promo_code%type
                         ,p_apply_tpc     IN varchar2 default null);

--- check if eligible for tpc
FUNCTION eligibleforTPC(p_ship_code      IN shex_voyage.ship_code%type
                       ,p_voyage         IN shex_voyage.voyage_no%type
                       ,p_booking_no     IN shex_pax_list.booking_no%type
                       ,p_promo_code     IN shex_tour_sales_hdr.promo_code%type
                       ,p_apply_tpc      IN VARCHAR2)
  RETURN VARCHAR2;


END SHEX_BUNDLING_PKG;

/
