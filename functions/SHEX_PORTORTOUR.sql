--------------------------------------------------------
--  DDL for Function SHEX_PORTORTOUR
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."SHEX_PORTORTOUR" (Voyage in varchar2, vTourPort in varchar2)
return varchar2
is

  vSQL      VARCHAR2(2000);
--  vTourPort varchar2(1);

  cursor cur_port is
    select distinct h.port_code || ' - ' || h.portname as port
      from SHEX_TOURMSTR_HDR h, SHEX_TOURMSTR_DTL l
     where h.tour_hdr_pk = l.tour_hdr_pk
       and l.voyage_no = voyage; --:P66_VOYAGE;

  cursor cur_tour is
    select distinct td.tour_subcode as tour
      from SHEX_TOUR_SALES_HDR sh,
           shex_tourmstr_dtl   td,
           shex_tourmstr_hdr   th
     where sh.tour_dtl_pk = td.tour_dtl_pk
       and td.tour_hdr_pk = th.tour_hdr_pk
       and td.voyage_no = voyage; --:P66_VOYAGE;

  rec_port cur_port%rowtype;
  rec_tour cur_tour%rowtype;
begin

  --vTourPort := 'P'; -- :P66_TOUR_OR_PORT;

  If (vTourPort = 'P') Then
    open cur_port;
    loop
      fetch cur_port
        into rec_port;

      exit when cur_port%NOTFOUND;
    --vsql = 'select rec_port.port from dual';
      select  rec_port.port
      into vSQL
      from dual;
      -- dbms_output.put_line(rec_port.port);
    end loop;
  else
    open cur_tour;
    loop
      fetch cur_tour
        into rec_tour;
      exit when cur_tour%NOTFOUND;

      select rec_tour.tour into vsql from dual;
   --vsql = 'select rec_tour.tour from dual';
      --dbms_output.put_line(rec_tour.tour);
    end loop;

  END if;

  return vSQL;

end;

/
