--------------------------------------------------------
--  DDL for Function GET_PARAM
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."GET_PARAM" 
(
  P_PARAM_NAME IN VARCHAR2
) RETURN VARCHAR2 AS

  /***********************************************************************************
    Description : Function to return shorex parameter defined in SHEX_PARAM table
    01/23/2014 Release 1.0 Initial release
    09/18/2014 Release 1.5.4 d 09182014 Added fnc description and exception handling
  ************************************************************************************/

  l_param_value shex_param.param_value%type;

BEGIN
  select param_value
    into l_param_value
    from shex_param
   where param_name = p_param_name;

  return l_param_value;

exception --- rnp 09/18/2014
  when no_data_found then
    shex_exception_handler_PKG.log_error('GET_PARAM_FNC',
                                         'get_param'||p_param_name,
                                          sqlcode,
                                          sqlerrm,
                                          'Error parameter not defined in the shex_param table...','SENDEMAIL');
    return(null);

  when others then
    shex_exception_handler_PKG.log_error('GET_PARAM_FNC',
                                         'get_param'||p_param_name,
                                         sqlcode,
                                         sqlerrm,
                                         'Error unknown error in get_param fnc ...','SENDEMAIL');
    return(null);

END GET_PARAM;

/
