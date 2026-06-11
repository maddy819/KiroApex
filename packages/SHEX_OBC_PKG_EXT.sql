--------------------------------------------------------
--  DDL for Package SHEX_OBC_PKG_EXT
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_OBC_PKG_EXT" AS

  --- 10/14/2016 rnp Count pre res tours
  FUNCTION GetPreResCnt(p_voyage_no in shex_tour_sales_hdr.voyage_no%type,
                       p_pax_booking_no in shex_tour_sales_hdr.pax_booking_no%type) RETURN NUMBER;

  --- 02/03/2016 rnp get obc amount from sales dtl with trtype either 'O'-onboard credit or 'A'-additional charges
  --- being used to check whether pax already have obc or not
  FUNCTION get_obc_amount(p_sales_pk in shex_tour_sales_hdr.sales_pk%type,
                         p_obc_trtype in shex_tour_sales_dtl.trtype%type,
                         p_obc_desc in shex_tour_sales_dtl.reason%type,
                         p_reason in shex_tour_sales_dtl.reason%type) RETURN  NUMBER;

  --- 10/14/2016 rnp added new parameter - credit type
  --- 02/03/2016 rnp loop thru claims and sales table filter by upload_status='Found a Match' and then call apply_obc procedure
  FUNCTION update_qualified_bookings (pVoyage in shex_voyage.voyage_no%type,
                                      pCredType in shex_obc_claims_ext.credit_type%type) return boolean;

  --- 10/14/2016 rnp added new parameter - credit type
  --- 02/03/2016 rnp check sales view for existing booking
  FUNCTION has_qualified_bookings (pShip in shex_obc_claims_ext.ship_code%type,
                                   pVoyage in shex_obc_claims_ext.voyage%type,
                                   pTourSubcode in shex_obc_claims_ext.tour_code%type,
                                   pBookingNo in shex_obc_claims_ext.pax_booking_no%type,
                                   pBkngStatus in varchar2,
                                   pTrnSource in varchar2,
                                   pCredType in shex_obc_claims_ext.credit_type%type) return VARCHAR2;

  --- 10/14/2016 rnp added new parameters - credit type and promotion code
  --- 02/03/2016 rnp insert into sales dtl table and update sales hdr table
  PROCEDURE apply_obc (p_stpd_id in shex_obc_claims_ext.dtl_id%type,
                       p_sales_pk in shex_tour_sales_dtl.sales_pk%type,
                       p_obc_desc in shex_tour_sales_dtl.reason%type,
                       p_obc_amt  in shex_tour_sales_dtl.amount%type,
                       pCredType in shex_obc_claims_ext.credit_type%type,
                       pPromoCode in shex_obc_claims_ext.promo_code%type default null);

  --- 10/14/2016 rnp mark records that are eligible for vol disc/rebate/promotions
  FUNCTION eligible_for_promo(pVoyage in shex_voyage.voyage_no%type
                             ,pCredType in shex_obc_claims_ext.credit_type%type) return boolean;

  --- 10/14/2016 rnp added new parameter - credit type
  --- 02/03/2016 rnp loop thru claims table filter by new record, unprocess, participant and approved
  FUNCTION validate_obc_claims (pVoyage in shex_voyage.voyage_no%type,
                               pCredType in shex_obc_claims_ext.credit_type%type) return boolean;

  --- 02/03/2016 rnp validate each claim
  PROCEDURE process_obc_claim(pVoyage in shex_voyage.voyage_no%type,
                              pCredType in shex_obc_claims_ext.credit_type%type);

  PROCEDURE get_participant_bkngno(p_voyage_no in shex_obc_claims_ext.voyage%type);

  --- 02/03/2016 rnp main procedure being called by dataload shell script
  PROCEDURE main;

END SHEX_OBC_PKG_EXT;

/
