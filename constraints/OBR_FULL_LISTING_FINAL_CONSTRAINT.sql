--------------------------------------------------------
--  Constraints for Table OBR_FULL_LISTING_FINAL
--------------------------------------------------------

  ALTER TABLE "SBSAPEX"."OBR_FULL_LISTING_FINAL" MODIFY ("OBR_FLF_ID" NOT NULL ENABLE);
  ALTER TABLE "SBSAPEX"."OBR_FULL_LISTING_FINAL" ADD CONSTRAINT "OBR_FLF_PK" PRIMARY KEY ("OBR_FLF_ID")
  USING INDEX "SBSAPEX"."OBR_FLF_IDX01"  ENABLE;
