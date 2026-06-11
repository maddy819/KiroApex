--------------------------------------------------------
--  DDL for Package SHEX_OBC_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_OBC_PKG" AS


  FUNCTION get_obc_amount(p_sales_pk in shex_tour_sales_hdr.sales_pk%type,
                          p_obc_trtype in shex_tour_sales_dtl.trtype%type,
                          p_obc_desc in shex_tour_sales_dtl.reason%type,
                          p_reason in shex_tour_sales_dtl.reason%type) RETURN  NUMBER;

  FUNCTION has_qualified_bookings (pShip in shex_obc_claims.stpc_ship_code%type,
                                  pVoyage in shex_obc_claims.stpc_voyage%type,
                                  pTourSubcode in shex_obc_claims.stpc_tour_code%type,
                                  pBookingNo in shex_obc_claims.stpd_booking_no%type,
                                  pBkngStatus in varchar2,
                                  pTrnSource in varchar2) return VARCHAR2;

  PROCEDURE apply_obc (p_stpd_id in shex_obc_claims.stpd_id%type,
                       p_sales_pk in shex_tour_sales_dtl.sales_pk%type,
                       p_obc_desc in shex_tour_sales_dtl.reason%type,
                       p_obc_amt  in shex_tour_sales_dtl.amount%type);


  PROCEDURE process_obc_claim(pVoyage in shex_voyage.voyage_no%type);

  PROCEDURE main;

END SHEX_OBC_PKG;

/
