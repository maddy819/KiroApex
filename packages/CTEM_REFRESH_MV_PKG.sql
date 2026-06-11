--------------------------------------------------------
--  DDL for Package CTEM_REFRESH_MV_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."CTEM_REFRESH_MV_PKG" is

  PROCEDURE refresh_ctem_voyage_postdte_mv;
  PROCEDURE refresh_ctem_locations_mv;
  PROCEDURE refresh_ctem_suppliers_mv;
  PROCEDURE refresh_ctem_products_mv;
  ---PROCEDURE refresh_ctem_mstr_ord_mv;
  PROCEDURE main_refresh;

end CTEM_REFRESH_MV_PKG;

/
