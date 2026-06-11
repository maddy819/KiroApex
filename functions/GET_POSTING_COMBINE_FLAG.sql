--------------------------------------------------------
--  DDL for Function GET_POSTING_COMBINE_FLAG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."GET_POSTING_COMBINE_FLAG" (P_SALES_DTL_PK IN number)
  RETURN VARCHAR2 AS

  l_post_flag varchar2(1);
  l_return_flag varchar2(1);
  l_post_resp_code number; --- 12/30/2014 rnp

BEGIN

/* 12/30/2014 rnp disabled to fine tune the query on posting details report
 --this function combine Failed records to pending records
  select distinct c.post_flag
    into l_return_flag
    from shex_tour_sales_dtl t, shex_post_return_code c
   where t.sales_dtl_pk = P_SALES_DTL_PK
    and t.post_resp_code = c.return_code(+);

  if (l_return_flag is null or l_return_flag = 'F' )then
    l_post_flag := 'P'; --for pending records if no return code found
  else
    select c.post_flag
      into l_post_flag
      from shex_post_return_code c
     where c.post_flag = l_return_flag
      and c.post_flag != 'F';
  end if;

  return l_post_flag;
*/

  --- 12/30/2014 rnp
  select distinct t.post_resp_code
    into l_post_resp_code
    from shex_tour_sales_dtl t
   where t.sales_dtl_pk = P_SALES_DTL_PK;

  if (l_post_resp_code is null or l_post_resp_code between 8000 and 8999 ) then  --- null or failed
    l_post_flag := 'P';  -- for pending records if no return code found
  elsif l_post_resp_code=0 then
    l_post_flag := 'S';  -- for successful records
  elsif l_post_resp_code=9998 then
    l_post_flag := 'N';  -- for no need to post  records
  elsif l_post_resp_code=9999 then
    l_post_flag := 'V';  -- for void records
  else
    l_post_flag := '%';  -- all records
  end if;

  return l_post_flag;

exception
  when no_data_found or too_many_rows then
    return(null);
end;

/
