--------------------------------------------------------
--  DDL for Function GET_PAX_COUNT_FN
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."GET_PAX_COUNT_FN" (P_VOYAGE IN shex_voyage.voyage_no%type)
  RETURN number AS

  l_pax_count             number := 0;
  l_ss_eoc                shex_voyage.eoc_status%type;
  l_shex_voy_status       shex_voyage.shex_voy_status%type;

begin
  -- 12/23 jl new for voyage status to include future
  select t.eoc_status, t.shex_voy_status
    into l_ss_eoc, l_shex_voy_status
    from shex_voyage t
   where t.voyage_no = P_VOYAGE;

  if (upper(l_ss_eoc) = 'ADVANCE' and l_shex_voy_status is NULL) then
    select count(*)
      into l_pax_count
      from shex_pax_list v
     where v.voyage = P_VOYAGE
       and nvl(v.pax_status, 'Y') in ('Y', 'C');
  else -- others including past, active, and advanced booking, or error
    select count(*)
      into l_pax_count
      from shex_pax_list v
     where v.voyage = P_VOYAGE
       and nvl(v.pax_status, 'X') in ('Y', 'E');
  end if;

  return l_pax_count;
exception
  when no_data_found or too_many_rows then
    return(0);
End;

/
