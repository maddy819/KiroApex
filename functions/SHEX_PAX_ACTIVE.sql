--------------------------------------------------------
--  DDL for Function SHEX_PAX_ACTIVE
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."SHEX_PAX_ACTIVE" (P_VOYAGE IN shex_tourmstr_dtl.voyage_no%type,
    P_PAX_STATUS in shex_pax_list.pax_status%type)
  RETURN varchar2 AS

  l_curr_eoc        shex_voyage.eoc_status%type;
  l_shex_voy_status shex_voyage.shex_voy_status%type;

begin

  select t.eoc_status, t.shex_voy_status
    into l_curr_eoc, l_shex_voy_status
    from shex_voyage t
   where t.voyage_no = P_VOYAGE;

  if (upper(l_curr_eoc) = 'ADVANCE' and l_shex_voy_status is null) then
    if nvl(P_PAX_STATUS,'Y') in ('Y','C') then
      return 'Y';
    else
      return 'N';
    end if;
  else
    if nvl(P_PAX_STATUS,'X') in ('Y','E') then
      return 'Y';
    else
      return 'N';
    end if;
  end if;
exception
  when no_data_found or too_many_rows then
    return 'N';
End;

/
