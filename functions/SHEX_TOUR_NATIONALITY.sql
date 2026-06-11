--------------------------------------------------------
--  DDL for Function SHEX_TOUR_NATIONALITY
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."SHEX_TOUR_NATIONALITY" (P_VOYAGE IN varchar2, P_PORT_DATE IN varchar2, P_COUNTRY IN varchar2, P_TYPE IN varchar2 )
return varchar2 is
  l_qry  VARCHAR2(32767);
  l_qry_tour_desc VARCHAR2(32767);

BEGIN

 l_qry := 'SELECT ' ||  '''f?p=:176:::::P0_CUSTOM_SEARCH:'||  '''' ||'|| d.tour_subcode'  ||' Detail, d.tour_subcode Tour ';
 l_qry_tour_desc := ',h.tour_sht_desc Description';

 --If this is return for report, add cour desc information
 If (P_TYPE = 'REPORT' )THEN
  l_qry := l_qry || l_qry_tour_desc;
  else
    l_qry := l_qry;
  end if;

  --Loop through the nationality
  FOR r1 IN (SELECT DISTINCT nationality
               FROM shex_pax_list
              where voyage = P_VOYAGE
            -- and nationality is not null
            and nationality in (SELECT distinct  pl.nationality
  from shex_tour_sales_hdr tsh,
       shex_tourmstr_hdr   h,
       shex_tourmstr_dtl   d,
       shex_tickets        tk,
       shex_pax_list       pl
 where h.tour_hdr_pk = d.tour_hdr_pk
   and d.tour_dtl_pk = tsh.tour_dtl_pk
   and d.tour_subcode = tk.tour_subcode(+)
   and d.voyage_no = tk.voyage(+)
   and tk.language_code(+) = 'ENG'
   and tsh.voyage_no = pl.voyage
   and tsh.pax_booking_no = pl.booking_no
   and tsh.voyage_no = P_VOYAGE-- 'B508N'
   and d.tour_Date =  to_date(P_PORT_DATE, 'mm/dd/yyyy')
   and h.tour_type = 'R'
)order by nationality desc

           ) LOOP
    l_qry  := l_qry||',' || 'count(decode( nationality,''' || r1.nationality || ''''|| ',' ||''''||r1.nationality||
             ''',null)) ' || '"'||r1.nationality || '"';

  END LOOP;
  --Trim off trailing comma
  l_qry := rtrim(l_qry, ',');

  l_qry := l_qry || '  from shex_tour_sales_hdr tsh,';
  l_qry := l_qry || '       shex_tourmstr_hdr h,';
  l_qry := l_qry || '       shex_tourmstr_dtl d,';
  l_qry := l_qry || '       shex_tickets tk,';
  l_qry := l_qry || '       shex_pax_list pl';
  l_qry := l_qry || ' where h.tour_hdr_pk=d.tour_hdr_pk';
  l_qry := l_qry || '   and d.tour_dtl_pk = tsh.tour_dtl_pk';
  l_qry := l_qry || '   and d.tour_subcode=tk.tour_subcode(+)';
  l_qry := l_qry || '   and d.voyage_no=tk.voyage(+)';
  l_qry := l_qry || '   and tk.language_code(+)=''ENG''';
  l_qry := l_qry || '   and tsh.voyage_no = pl.voyage ';
  l_qry := l_qry || '   and tsh.pax_booking_no = pl.booking_no';
  l_qry := l_qry || '   and tsh.voyage_no = ' || ''''|| P_VOYAGE ||'''';
  l_qry := l_qry || '   and d.tour_Date =' || ''''  || to_date(P_PORT_DATE, 'mm/dd/yyyy') ||'''';
  l_qry := l_qry || '   and h.tour_type = ''R''';

  l_qry := l_qry || '   and d.tour_subcode in (select distinct ts.tour_subcode';
  l_qry := l_qry || '   from SHEX_TOUR_WITH_SALES_V ts, shex_pax_list p';
  l_qry := l_qry || '   where ts.voyage_no = p.voyage and ts.pax_booking_no = p.booking_no';
  l_qry := l_qry || '     and ts.voyage_no = ' || ''''|| P_VOYAGE ||'''';
  l_qry := l_qry || '  and p.nationality like '|| ''''||P_COUNTRY ||'%' ||''''||')';

  If (P_TYPE = 'REPORT' )THEN

  l_qry := l_qry || 'GROUP BY d.tour_subcode,h.tour_sht_desc  order by d.tour_subcode' ;
  else
  l_qry := l_qry || 'GROUP BY d.tour_subcode  order by d.tour_subcode' ;
  end if;


  RETURN l_qry;
  exception when no_data_found then
    return('select null from dual;');
END shex_tour_nationality;

/
