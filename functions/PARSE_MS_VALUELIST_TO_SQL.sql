--------------------------------------------------------
--  DDL for Function PARSE_MS_VALUELIST_TO_SQL
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."PARSE_MS_VALUELIST_TO_SQL" (p_delimited_str_list IN VARCHAR2,
                                                     p_value_delimiter    IN VARCHAR2 DEFAULT ':')
  RETURN value_list_tt
  pipelined IS
  l_ret_tab apex_application_global.vc_arr2;
BEGIN
  l_ret_tab := apex_util.string_to_table(p_delimited_str_list,
                                         p_value_delimiter);
  for i in 1 .. l_ret_tab.COUNT loop
    PIPE ROW(value_list_to(l_ret_tab(i)));
  end loop;
  return;
END parse_ms_valuelist_to_sql;

/
