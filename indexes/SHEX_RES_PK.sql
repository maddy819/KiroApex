--------------------------------------------------------
--  DDL for Index SHEX_RES_PK
--------------------------------------------------------

  CREATE UNIQUE INDEX "SBSAPEX"."SHEX_RES_PK" ON "SBSAPEX"."SHEX_RES" ("RES_PK") 
  PCTFREE 10 INITRANS 2 MAXTRANS 255 COMPUTE STATISTICS 
  STORAGE( INITIAL 65536 NEXT 1048576 MINEXTENTS 1 MAXEXTENTS 2147483645)
  TABLESPACE "SBSAX_DATA" ;
