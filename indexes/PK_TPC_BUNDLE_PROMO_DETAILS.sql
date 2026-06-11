--------------------------------------------------------
--  DDL for Index PK_TPC_BUNDLE_PROMO_DETAILS
--------------------------------------------------------

  CREATE UNIQUE INDEX "SBSAPEX"."PK_TPC_BUNDLE_PROMO_DETAILS" ON "SBSAPEX"."TPC_BUNDLE_PROMO_DETAILS" ("PROMO_RULE_ID") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  TABLESPACE "SBSAX_DATA" ;
