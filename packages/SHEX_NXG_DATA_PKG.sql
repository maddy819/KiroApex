--------------------------------------------------------
--  DDL for Package SHEX_NXG_DATA_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_NXG_DATA_PKG" is

  procedure NXG_reports(p_voyage_no shex_voyage.voyage_no%type);

  FUNCTION REMOVE_SPECIAL_CHAR(P_STRING_VALUE IN VARCHAR2) RETURN VARCHAR2;

end SHEX_NXG_DATA_PKG;

/
