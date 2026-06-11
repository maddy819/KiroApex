--------------------------------------------------------
--  DDL for Package SHEX_MULTIPLE_TOURS_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_MULTIPLE_TOURS_PKG" is

  FUNCTION get_tour_date(pVoyage in VARCHAR2, pPortname in VARCHAR2, pTourDate in DATE) RETURN DATE;
  FUNCTION get_next_tourcode(pVoyage in VARCHAR2, pPortname in VARCHAR2, pTourSubcode in VARCHAR2, pTourCode in VARCHAR2) return varchar2;
  PROCEDURE update_collection(p_voyage in varchar2, p_portname in varchar2, p_tour_date in date,p_search_tour in varchar2);
  PROCEDURE create_tours_by_port(p_voyage in varchar2, p_portname in varchar2);

end SHEX_MULTIPLE_TOURS_PKG;

/
