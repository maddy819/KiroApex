--------------------------------------------------------
--  Ref Constraints for Table SHEX_CAMPAIGN_DTL
--------------------------------------------------------

  ALTER TABLE "SBSAPEX"."SHEX_CAMPAIGN_DTL" ADD CONSTRAINT "SHEX_CAMPAIGN_DTL_FK" FOREIGN KEY ("CAMPAIGN_HDR_PK")
	  REFERENCES "SBSAPEX"."SHEX_CAMPAIGN_HDR" ("CAMPAIGN_PK") ENABLE;
