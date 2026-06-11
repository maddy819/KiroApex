--------------------------------------------------------
--  DDL for Package CTEM_SHIP_BUILD_MV_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."CTEM_SHIP_BUILD_MV_PKG" is

 -- Public declarations
  nInvtryDay_Bar   number default to_number(ctem_get_param('INVTRYDAY_BAR'));
  nInvtryDay_Food  number default to_number(ctem_get_param('INVTRYDAY_FOOD'));
  nInvtryDay_Hotel number default to_number(ctem_get_param('INVTRYDAY_HOTEL'));
  nInvtryDay_Photo number default to_number(ctem_get_param('INVTRYDAY_PHOTO'));
  nTopNth          number default to_number(ctem_get_param('RANKING_TOPNTH'));
  nOrdRcvdMth      number default to_number(ctem_get_param('VO_RCVD_MTH'));
  nExpDlvryDay     number default to_number(ctem_get_param('EXP_DLVRY_DAY'));
  nMAxDaysToOrder  number default to_number(ctem_get_param('MAX_DAYS_TO_ORDER'));
  cGLPaxCnt        varchar2(150) default ctem_get_param('GLCODE_PAXCNT');

  PROCEDURE passwordChange(p_username in varchar2,p_new_pword in varchar2);

  PROCEDURE passwordReset(p_username in varchar2);

  FUNCTION getCognosPaxCnt(p_voyage IN VARCHAR2, p_begin_date IN DATE) RETURN NUMBER;

  FUNCTION existVoySS(p_begin_date IN DATE) RETURN VARCHAR2 ;

  FUNCTION getFirstDayPaxCnt(/*p_ship_code in varchar2, p_voyage IN VARCHAR2,*/ p_begin_date IN DATE) RETURN NUMBER;

  FUNCTION getVoyStatus(p_location_id IN NUMBER, p_voyage IN VARCHAR2) RETURN VARCHAR;

  FUNCTION getSkuInvtryDays(p_location_id IN NUMBER, p_product_id IN NUMBER) RETURN NUMBER;

  FUNCTION getDeptInvtryDays(p_dept_name IN VARCHAR2) RETURN NUMBER;

  FUNCTION getPaxCount(p_location_id IN NUMBER, p_post_date IN DATE) RETURN NUMBER;

  FUNCTION getVoyDuration(p_location_id IN NUMBER, p_post_date IN DATE) RETURN NUMBER;

  FUNCTION getOrderDays(p_dept in VARCHAR2, p_mo_date in DATE, p_dlvry_date in DATE, p_num_days IN NUMBER) RETURN NUMBER;

  FUNCTION moHdrExists(p_brand in varchar2, p_location_id in number,
                       p_inv_hdr_master_order_pk in number) RETURN NUMBER;

  FUNCTION moDtlExists(p_brand in varchar2, p_location_id in number,
                     p_inv_hdr_master_order_pk in number, p_inv_dtl_master_order_pk in number) RETURN NUMBER;
  ---FUNCTION get_param(p_param_name IN VARCHAR2) RETURN VARCHAR2;

  --- update season list
  PROCEDURE refresh_SeasonList;

  --- update master order history tables
  PROCEDURE update_mo_history(p_brand in varchar2, p_ship  in varchar2 default ctem_get_param('SHIP_RESCODE'));

  --- import plan from Cognos
  PROCEDURE import_plan;

  --- export master order for corporate use
  PROCEDURE export_mo_hdr(p_brand in varchar2 DEFAULT 'PCL'
                         ,p_ship  in varchar2 DEFAULT ctem_get_param('SHIP_RESCODE'));

  --- top 5 sku onhand qty, onhand value, cost variance
  PROCEDURE refresh_topsku_mv(p_brand in varchar2
                             ,p_ship  in varchar2 default ctem_get_param('SHIP_RESCODE'));

  --- consumption
  PROCEDURE refresh_ctem_consumption_mv(p_brand in varchar2
                                       ,p_ship in varchar2 default ctem_get_param('SHIP_RESCODE'));

  /*
   job calls this prc and schedule to run every 30 minutes
   refresh master order mv (created, not sent and submitted status)
   aft calling export_mo_hdr procedure to generate the mo file and send to corporate (using ctem_mo_mv and ctem_mo_dtl_mv)
  */
  PROCEDURE refresh_mo_mv(p_brand in varchar2
                         ,p_ship  in varchar2 default ctem_get_param('SHIP_RESCODE'));

  --- refresh top 5, consumption and food cost
  PROCEDURE refresh_tcf(p_brand in varchar2
                       ,p_ship  in varchar2 default  ctem_get_param('SHIP_RESCODE'));

  --- refresh food mv
  PROCEDURE refresh_food(p_brand in varchar2
                        ,p_ship  in varchar2 default  ctem_get_param('SHIP_RESCODE'));

  --- days to consume onhand and days since received
  PROCEDURE refresh_days_ohc_mv(p_brand in varchar2
                               ,p_ship  in varchar2 default ctem_get_param('SHIP_RESCODE'));


  --- NOT IN USE master order submitted status
  PROCEDURE niu_refresh_mo_submitted(p_brand in varchar2
                                ,p_ship  in varchar2);

  --- NOT IN USE
  PROCEDURE niu_refresh_days_rcv_mv(p_brand in varchar2
                               ,p_ship  in varchar2);

end CTEM_SHIP_BUILD_MV_PKG;

/
