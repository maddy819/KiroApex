--------------------------------------------------------
--  DDL for Package SHEX_ELITE_DISCOUNT_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_ELITE_DISCOUNT_PKG" as

  -- Author  : PC03526
  -- Created : 5/13/2021 10:57:56 PM
  -- Purpose : This package is mainly to deal with Elite Pax benefit, getting 10% off from qualified tours

  --Call this procedure when vaoyge change to current
  gc_scope_prefix constant varchar2(35) := 'sbsapex.SHEX_ELITE_DISCOUNT_PKG.';

  procedure ElitePaxDiscount;

  function is_ws_connection_ok return number;
  --
  PROCEDURE GetTourlistFromCorp;

  FUNCTION CheckLoyaltyExTours(p_tour_hdr_pk in number) return varchar2;

end SHEX_ELITE_DISCOUNT_PKG;

/

  GRANT EXECUTE ON "SBSAPEX"."SHEX_ELITE_DISCOUNT_PKG" TO "ORDS_PUBLIC_USER";
  GRANT EXECUTE ON "SBSAPEX"."SHEX_ELITE_DISCOUNT_PKG" TO PUBLIC;
  GRANT EXECUTE ON "SBSAPEX"."SHEX_ELITE_DISCOUNT_PKG" TO "APEX_PUBLIC_USER";
