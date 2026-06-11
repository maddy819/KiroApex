--------------------------------------------------------
--  DDL for Function CTEM_GET_PARAM
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."CTEM_GET_PARAM" 
(
  P_PARAM_NAME IN VARCHAR2
) RETURN VARCHAR2 AS

  l_param_value ctem_param.param_value%type;

BEGIN
  select param_value
    into l_param_value
    from ctem_param
   where param_name = p_param_name;

  return l_param_value;

exception
  when others then
       raise_application_error(-20000, 'Error in GET_CTEM_PARAM.CTEM_GET_PARAM fnc '||' '||sqlerrm);

END CTEM_GET_PARAM;

/
