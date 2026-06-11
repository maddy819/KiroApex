--------------------------------------------------------
--  DDL for Function SHEX_SUBCODE_LETTER
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."SHEX_SUBCODE_LETTER" (p_voyage in varchar2,
                                                p_tour_hdr_pk in number)
return varchar2 AS l_tour_subcode varchar2(10);

    l_next_letter varchar2(10);

begin

    select *
    into l_next_letter
    from(
    SELECT SUBSTR('ABCDEFGHIJKLMNOPQRTUWXYZ',    --- rnp 7/4/2018 aside from S for Special tours, exclude V as well for Discovery tours and
                  DECODE(MOD(ROWNUM, 26), 0, 26, MOD(ROWNUM, 26)),
                  1)
    FROM DUAL
    CONNECT BY LEVEL <= 26
    minus
    select substr(tour_subcode,7,1)
      from shex_tourmstr_dtl
         where tour_hdr_pk = p_tour_hdr_pk   --:P11_TOUR_HDR_PK
         and voyage_no = p_voyage            --:P0_VOYAGE
         order by 1 asc) a
         where rownum =1;

    select substr(tour_subcode,1,6)
    into l_tour_subcode                      --:P11_TOUR_SUBCODE
    from shex_tourmstr_dtl
    where tour_hdr_pk = p_tour_hdr_pk        --:P11_TOUR_HDR_PK
    and voyage_no = p_voyage                 --:P0_VOYAGE
    and rownum = 1
    order by 1 asc;

    l_tour_subcode := l_tour_subcode || l_next_letter;

return l_tour_subcode;

end shex_subcode_letter;

/
