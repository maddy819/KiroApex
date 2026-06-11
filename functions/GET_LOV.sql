--------------------------------------------------------
--  DDL for Function GET_LOV
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."GET_LOV" (p_page_no in number, p_embark_date in varchar2)
  return varchar2 AS
    l_lov varchar2(4000);
  BEGIN
    l_lov :=
          'select voyage_no r, voyage_no v '||
          'from shex_voyage v '||
          'where v.embark_date >=  to_date(GET_PARAM(''XPLORE_GOLIVE_DATE''),''MM/DD/YYYY'') '||
          '  and v.embark_date <= to_date(substr('''||p_embark_date||''',1,10),''YYYY-MM-DD'') '||
          'order by v.embark_date desc';
    if p_page_no in (51) then
      null;--add page specific code
    end if;
    return l_lov;
END get_lov;

/
