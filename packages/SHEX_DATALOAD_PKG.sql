--------------------------------------------------------
--  DDL for Package SHEX_DATALOAD_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_DATALOAD_PKG" is

  FUNCTION can_get_voucher(p_voyage in shex_pax_list.voyage%type,p_tour_dtl_pk in shex_tourmstr_dtl.tour_dtl_pk%type) return boolean;
  FUNCTION get_voy_embark_date(pVoyage in VARCHAR2, pTourSubcode in VARCHAR2, pBookingNo in VARCHAR2) return varchar2;
  FUNCTION get_voy_embark_portcode(pVoyage in VARCHAR2, pTourSubcode in VARCHAR2, pBookingNo in VARCHAR2) return varchar2;
  FUNCTION get_voy_embark_portname(pVoyage in VARCHAR2, pTourSubcode in VARCHAR2, pBookingNo in VARCHAR2)  return varchar2;
  FUNCTION check_pax_status(p_voyage in shex_pax_list.voyage%type,p_pax_booking_no in shex_pax_list.booking_no%type) return varchar2;
  FUNCTION get_vendor_id(pVendorCode in VARCHAR2) RETURN NUMBER;
  FUNCTION get_pax_bkngno(pVoyage in VARCHAR2, pBookingNo in VARCHAR2) RETURN VARCHAR2;
  FUNCTION get_tourDtlPk(pVoyage in VARCHAR2, pTourId in VARCHAR2) RETURN VARCHAR2;
  function update_tour_voucher return boolean;
  function set_empl_price return boolean;
  function insert_alternate_tours return boolean;
  PROCEDURE insert_tour_dtl(pHdrSeq in NUMBER, pTourCode in VARCHAR2);
  function insert_tour_hdr return boolean;
  FUNCTION insert_pre_res_voucher return boolean;
  function insert_pre_reservation return boolean;
  function insert_pre_reservation_next return boolean;
  FUNCTION get_port_code(pVoyage in VARCHAR2, pTourSubcode in VARCHAR2) return varchar2;
  FUNCTION get_port_name(pVoyage in VARCHAR2, pTourSubcode in VARCHAR2) return varchar2;
  FUNCTION get_port_date(pVoyage in VARCHAR2, pTourSubcode in VARCHAR2) return varchar2;
  PROCEDURE process_loaded_tour_preres;
  PROCEDURE insert_pricing;
  procedure process_file_27_81 (p_voyage in varchar2); --03302022
end SHEX_DATALOAD_PKG;

/
