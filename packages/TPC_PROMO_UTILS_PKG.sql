--------------------------------------------------------
--  DDL for Package TPC_PROMO_UTILS_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."TPC_PROMO_UTILS_PKG" IS
/*
********************************************************************************************************************************
  Author  : Kiran Rajasekharan
  Created : 2019-11-22
  Purpose : Promotion details move to the ship side
  All trapped errors found in logger.logger_logs
  © 2017 Holland America Group

********************************************************************************************************************************
*/
  SUBTYPE t_promo_rule_id IS tpc_promo_credit_details.promo_rule_id%TYPE;
  SUBTYPE t_ship_code IS tpc_promo_credit_details.ship_code%TYPE;
  SUBTYPE t_voyage IS tpc_promo_credit_details.voyage%TYPE;
  SUBTYPE t_booking_no IS tpc_promo_credit_details.booking_num%TYPE;
  SUBTYPE t_pax_participant_id IS tpc_promo_credit_details.participant_id%TYPE;

--------------------------------------------------------------------------------------------------------------------------------
    PROCEDURE p_GetPromoBundleDataFromCorp(p_ship_code IN t_ship_code := NULL,
                                           p_voyage in t_voyage := NULL );                                                      -- 05052020 KR: To get Bundle and promotion basic details
    PROCEDURE p_GetPromoDataFromCorp(p_ship_code IN t_ship_code := NULL,
                                     p_voyage in t_voyage := NULL);                                                             -- 05052020 KR: To get all the promo activated/redeemed pax details
    PROCEDURE p_getVoyageRestData;                                                                                              -- 05052020 KR: Rest call from job
--------------------------------------------------------------------------------------------------------------------------------
END tpc_promo_utils_pkg;

/
