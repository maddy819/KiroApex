--------------------------------------------------------
--  DDL for Package SHEX_INITLOAD_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_INITLOAD_PKG" is

  PROCEDURE insert_tour_dtl(pHdrSeq in NUMBER, pTourCode in VARCHAR2);
  PROCEDURE insert_tour_hdr;
  PROCEDURE tour_dataload;

end SHEX_INITLOAD_PKG;

/
