--------------------------------------------------------
--  DDL for Procedure SET_CURRENT_VOYAGE
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "SBSAPEX"."SET_CURRENT_VOYAGE" AS
  l_voyage_no shex_voyage.voyage_no%type;
  l_embark_date varchar2(10);
  l_disembark_date varchar2(10);
BEGIN
  BEGIN
    select voyage_no,
           to_char(embark_date, 'YYYY-MM-DD') embark_date,
           to_char(disembark_date, 'YYYY-MM-DD') disembark_date
      into l_voyage_no,
           l_embark_date,
           l_disembark_date
      from shex_voyage
     where current_voyage = 'true';
  EXCEPTION
    when no_data_found then
      null;
  END;

  apex_util.set_session_state('F105_VOYAGE', l_voyage_no);
  apex_util.set_session_state('F105_EMBARK', l_embark_date);
  apex_util.set_session_state('F105_DISEMBARK', l_disembark_date);
  apex_util.set_session_state('P0_VOYAGE', l_voyage_no);
END set_current_voyage;

/
