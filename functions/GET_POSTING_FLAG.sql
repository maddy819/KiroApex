--------------------------------------------------------
--  DDL for Function GET_POSTING_FLAG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."GET_POSTING_FLAG" (P_SALES_DTL_PK IN number)
  RETURN VARCHAR2 AS
  l_post_flag varchar2(1);

  l_return_code varchar2(10);
BEGIN

  select post_resp_code --substr(t.post_resp_msg, 1, instr(t.post_resp_msg, ':') - 1)

    into l_return_code
    from shex_tour_sales_dtl t
   where t.sales_dtl_pk = P_SALES_DTL_PK
  ;

  if l_return_code is null then
    l_post_flag := 'P'; --for pending records if no return code found
  else
    select c.post_flag
      into l_post_flag
      from shex_post_return_code c
     where c.return_code = l_return_code;
  end if;

  return l_post_flag;

exception
  when no_data_found or too_many_rows then
    return(null);
end;

/
