--------------------------------------------------------
--  DDL for Procedure SHEX_PARAM_UPDATE
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "SBSAPEX"."SHEX_PARAM_UPDATE" (p_param_name in varchar2
                                             ,p_param_value in varchar2
                                             ,p_switch in varchar2) is

 cParamValue shex_param.param_value%type;

--- update shex_param table

begin

 select p.param_value
   into cParamValue
   from shex_param p
  where param_name = p_param_name;

  if nvl(p_switch,'N') = 'Y' then  --- p_switch = Y if the value is either YES or NO
    update shex_param p
       set param_value = case when cParamValue='YES' then 'NO'
                              when cParamValue='NO' then 'YES' else param_value end
     where param_name = p_param_name;

  else --- p_switch = N if value is neither YES nor NO
    update shex_param p
       set param_value = p_param_value
     where param_name = p_param_name;
  end if;

  commit;

 exception
   when no_data_found then
     raise_application_error(-20000, 'Parameter name '||p_param_name||' does not exists in the shex_param table '||sqlerrm);
   when others then
     raise_application_error(-20000, 'Error in shex_param_update prc '||sqlerrm);

end;

/
