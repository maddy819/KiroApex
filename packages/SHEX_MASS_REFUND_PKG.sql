--------------------------------------------------------
--  DDL for Package SHEX_MASS_REFUND_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_MASS_REFUND_PKG" AS
  --used for page 66 and 77

  procedure init_collections;
  PROCEDURE clear_collections;
  PROCEDURE update_refund_amounts(P_TOUR_OR_PORT   in varchar2,
                                  P_ADULT_OR_CHILD in varchar2,
                                  P_REFUND_TYPE    in varchar2,
                                  P_REFUND_MODE    in varchar2,
                                  P_PCT_OR_AMNT    in varchar2,
                                  P_VOYAGE         in varchar2);

END SHEX_MASS_REFUND_PKG;

/
