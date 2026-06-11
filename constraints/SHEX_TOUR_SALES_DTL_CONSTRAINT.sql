--------------------------------------------------------
--  Constraints for Table SHEX_TOUR_SALES_DTL
--------------------------------------------------------

  ALTER TABLE "SBSAPEX"."SHEX_TOUR_SALES_DTL" MODIFY ("SALES_DTL_PK" NOT NULL ENABLE);
  ALTER TABLE "SBSAPEX"."SHEX_TOUR_SALES_DTL" ADD CONSTRAINT "SHEX_TOUR_SALES_DTL" PRIMARY KEY ("SALES_DTL_PK")
  USING INDEX "SBSAPEX"."SHEX_TOUR_SALES_DTL_N1"  ENABLE;
