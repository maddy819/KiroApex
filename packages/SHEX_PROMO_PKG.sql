--------------------------------------------------------
--  DDL for Package SHEX_PROMO_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_PROMO_PKG" AS

 --- 10/14/2016 rnp get promotion code being called from Page 30 on click select all checkbox  and on click select booking checkbox
 FUNCTION GetPromoCode(p_sales_pk in shex_tour_sales_hdr.sales_pk%type,
                       p_trtype in shex_tour_sales_dtl.trtype%type) RETURN VARCHAR2;

 --- 10/14/2016 rnp get promotion's minimum number of tours to qualify
 FUNCTION GetPromoMin(p_promo_code shex_tour_promo_rules.promo_code%type) RETURN NUMBER;

 --- 10/14/2016 rnp count number of tours eligible for promotions (sales table + collections)
 FUNCTION GetCntDiscTour(p_voyage_no in shex_tour_sales_hdr.voyage_no%type,
                         p_booking_no in shex_tour_sales_hdr.pax_booking_no%type,
                         p_promo_code in varchar2) RETURN NUMBER;
                         ---p_promo_code in shex_tour_sales_dtl.promo_code%type) RETURN NUMBER;
END SHEX_PROMO_PKG;

/
