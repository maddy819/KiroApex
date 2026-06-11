--------------------------------------------------------
--  DDL for Trigger AD_CTEM_PARAM
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."AD_CTEM_PARAM" 
  after delete on "CTEM_PARAM"
  for each row

declare
  p_type varchar2(1);
  p_table_desc varchar2(100);

begin
  select nvl(comments,'System Parameters') into p_table_desc
    from all_tab_comments
   where table_name='CTEM_PARAM';

   p_type:='D';
end;

/
ALTER TRIGGER "SBSAPEX"."AD_CTEM_PARAM" ENABLE;
