--------------------------------------------------------
--  DDL for Package SHEX_SALES_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_SALES_PKG" AS

  /*******************************************************************************
    Author : Patrick Bélanger, Insum Solutions
    Date : 01/20/2014
    Description : Package for booking new tours and doing refunds.
  *******************************************************************************
    Author : Patrick Bélanger, Insum Solutions
    Date : 07/21/2014
    Description : Removed some parameters for apply_cancellation. They will be
                  queried from p_sales_pk.
  *******************************************************************************
    09/17/2014 STee: Updated transfer_charges to add sales_dtl_pk of cancelled record
                   : to print transfer tickets.
  *******************************************************************************
    Author : Patrick Bélanger, Insum Solutions
    Date : 02/03/2015
    Description : Added p_device_used parameter to add_tour_sale procedure.
  *******************************************************************************
    Author : Patrick Bélanger, Insum Solutions
    Date : 02/25/2015
    Description : Removed p_device_used parameter to add_tour_sale procedure.
                  Added p_booking_flag parameter to add_tour_sale procedure.
  *******************************************************************************/
  /*
    04/06/2015 rnp Release 3.1.1 b New parameter added to add_tour_sale procedure - p_waitlist_reason
                                   Included the new parameter in inserting record to shex_tour_sales_dtl
    07/07/2015 rnp Release 3.5.1 b Updated get_refund_amount fnc. To allow additional charges for tour with promo applied that had been cancelled
    05/04/2020 rnp Release x.x.x b Updated apply_cancellation procedure to manage cancellation of tours with TPC
  */

  --- rnp 2/14/2025 for promo discount
  FUNCTION hasPromoDiscount(p_tour_dtl_pk in number )  return number;
	
  --- rnp 04/27/2016 declare default value of batch_status_code/batch_msg
  l_reserved         shex_booking_queue.batch_status_code%type  default '1002';
  l_reservedMsg      shex_booking_queue.batch_msg%type  default 'Reserved';
  l_reserveErr       shex_booking_queue.batch_status_code%type  default '1020';
  l_reserveErrMsg    shex_booking_queue.batch_msg%type  default 'Unable to reserve booking. Please ask Front Desk for assistance.';

  procedure add_tour_sale (p_trans_number in shex_tour_sales_hdr.trans_number%type,
                           p_tour_dtl_pk in shex_tour_sales_hdr.tour_dtl_pk%type,
                           p_pax_booking_no in shex_tour_sales_hdr.pax_booking_no%type,
                           p_pax_status in shex_tour_sales_hdr.pax_status%type,
                           p_pax_type in shex_tour_sales_hdr.pax_type%type,
                           p_ticket_type in shex_tour_sales_hdr.ticket_type%type,
                           p_sale_price in shex_tour_sales_hdr.sale_price%type,
                           p_charged_to in shex_tour_sales_hdr.charged_to%type,
                           p_language in shex_tour_sales_hdr.language%type,
                           p_discount in shex_tour_sales_hdr.discount%type,
                           p_pricing_hdr_pk in shex_price_hdr.pricing_hdr_pk%type,
                           p_bkng_status in shex_tour_sales_hdr.bkng_status%type,
                           p_trn_source in shex_tour_sales_hdr.trn_source%type,
                           p_sales_pk out shex_tour_sales_hdr.sales_pk%type,
                           p_waitlist_reason in shex_tour_sales_dtl.reason%type default null,  --- 04/06/2015 rnp
                           p_booking_flag in shex_tour_sales_dtl.booking_flag%type default null,
                           p_booking_source in varchar2 default null,  --- rnp 04/27/2016
                           p_queue_pk in shex_booking_queue.queue_pk%type default null,
                           p_confirm_code in varchar2 default null,
                           p_device in varchar2 default null --pc28624 09/05/2024 -- for new device parameter in WS
                           );

  procedure add_discount  (p_sales_pk in shex_tour_sales_hdr.sales_pk%type,
                           p_tour_dtl_pk in shex_tour_sales_hdr.tour_dtl_pk%type,
                           p_discount in shex_tour_sales_hdr.discount%type,
                           p_pricing_hdr_pk in shex_price_hdr.pricing_hdr_pk%type);


  function get_refund_amount (p_sales_pk in shex_tour_sales_dtl.sales_pk%type,
                              p_refund_type in shex_tour_sales_dtl.trtype%type,
                              p_amount in varchar2,
                              p_percent in varchar2)
    return number;

  /*******************************************************************************
    Name : IS_REFUND_AMOUNT_ALTERED
    Description : Function that determine if the refund amount entered by the
                  user will be altered because of an over charge or over refund.
    Parameters :
      - p_sales_pk: id of the sales header
      - p_refund_type: "P" for partial refund
                       "F" for full refund
      - p_amount: amount of the refund
      - p_percent: percent of the refund
    Return : 'Y' or 'N'
    Author : Patrick Bélanger, Insum Solutions
    Date : 11/13/2014
  *******************************************************************************/

  function is_refund_amount_altered (p_sales_pk in shex_tour_sales_dtl.sales_pk%type,
                                     p_refund_type in shex_tour_sales_dtl.trtype%type,
                                     p_amount in varchar2,
                                     p_percent in varchar2)
    return varchar2;

  /*****************************************************************************
    Name : APPLY_REFUND
    Description : Procedure to apply a refund on a booking
    Parameters
    - p_sales_pk: id of the sales header
    - p_refund_type: "P" for partial refund
                     "F" for full refund
    - p_adj_amount: amount to be refunded (only if partial refund)
    - p_adj_percent: percent to be refunded (only if partial refund)
    - p_reason: reason for the refund
    - p_post: determine if we do a live post to Shipstar
              "POST" for live posting
              "NO POST" for delayed posting

    Author : Patrick Bélanger, Insum Solutions
    Date : 10/23/2014
    Description : Added p_post parameter to determine if we need a live posting.
  *****************************************************************************/
  procedure apply_refund (p_sales_pk in shex_tour_sales_dtl.sales_pk%type,
                          p_refund_type in shex_tour_sales_dtl.trtype%type,
                          p_adj_amount in shex_tour_sales_dtl.adj_amount%type,
                          p_adj_percent in shex_tour_sales_dtl.adj_percent%type,
                          p_reason in shex_tour_sales_dtl.reason%type,
                          p_post in varchar2 default 'NOPOST',
                          p_reason_category in shex_tour_sales_dtl.reason_category%type default NULL,
                          p_is_mass_refund   IN VARCHAR2 DEFAULT 'N'); --- jl 4/21/2016 added reason category

  /*****************************************************************************
    Name : APPLY_CANCELLATION
    Description : Procedure to apply a cancellation on a booking
    Parameters
    - p_sales_pk: id of the sales header
    - p_reason: reason for the cancellation
    - p_post: determine if we do a live post to Shipstar
              "POST" for live posting
              "NO POST" for delayed posting

    Author : Patrick Bélanger, Insum Solutions
    Date : 10/23/2014
    Description : Added p_post parameter to determine if we need a live posting.
  *****************************************************************************/
  procedure apply_cancellation (p_sales_pk in shex_tour_sales_dtl.sales_pk%type,
                                p_reason in shex_tour_sales_dtl.reason%type,
                                p_post in varchar2 default 'NOPOST',
                                p_reason_category in shex_tour_sales_dtl.reason_category%type default NULL,
                                p_is_mass_cancel   IN VARCHAR2 DEFAULT 'N'); -- jl 4/21/2016 added reason category


  FUNCTION promocodeNotExists(p_sales_pk in number, p_promo_code in varchar2)  return number;
  procedure transfer_charges (p_new_booking_no in shex_tour_sales_hdr.pax_booking_no%type);
  FUNCTION checkPromoApplied(p_sales_pk in number,p_type in varchar2) return number;
   FUNCTION checkLoyalty(p_voyage IN VARCHAR2, p_booking_no IN VARCHAR2) RETURN VARCHAR2;
END SHEX_SALES_PKG;

/
