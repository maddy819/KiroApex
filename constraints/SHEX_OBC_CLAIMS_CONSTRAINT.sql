--------------------------------------------------------
--  Constraints for Table SHEX_OBC_CLAIMS
--------------------------------------------------------

  ALTER TABLE "SBSAPEX"."SHEX_OBC_CLAIMS" ADD CONSTRAINT "SHEX_OBC_CLAIMS_U1" UNIQUE ("OBC_ID", "STPC_SHIP_CODE", "STPC_VOYAGE", "STPC_TOUR_CODE", "STPD_BOOKING_NO") DISABLE;
