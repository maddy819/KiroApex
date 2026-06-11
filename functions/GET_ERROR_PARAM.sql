--------------------------------------------------------
--  DDL for Function GET_ERROR_PARAM
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."GET_ERROR_PARAM" (p_error_code in varchar2,
                                           p_col_name in varchar2) RETURN VARCHAR2 AS

  /*******************************************************************************
    Description : Function to identify incomplete set-up of the following before user can even start processing a booking
                     Payer Shipstar Validation
                     Transfer/Shuttle Setup
                     Participant Shipstar Validation
                     Ticket Verbiage
                     Tour Setup
                  Called from Issue Detail Report page (one of the checklist from Home page)
    05/07/2014 Release 1.0 Initial release
    09/18/2014 Release 1.5.4 d 09182014 Added fnc description and exception handling
  *******************************************************************************/

  l_value varchar2(1000);

BEGIN
   if p_col_name='ERROR_CODE' then
   select error_code
     into l_value
     from shex_error_code
    where error_code = p_error_code;
  end if;

  if p_col_name='ERROR_DESC' then
   select error_desc
     into l_value
     from shex_error_code
    where error_code = p_error_code;
  end if;

  if p_col_name='ACTIONS' then
   select actions
     into l_value
     from shex_error_code
    where error_code = p_error_code;
  end if;

  if p_col_name='ATTRIBUTE1' then --- application page id
   select attribute1
     into l_value
     from shex_error_code
    where error_code = p_error_code;
  end if;

  if p_col_name='ATTRIBUTE2' then --- application page name
   select attribute2
     into l_value
     from shex_error_code
    where error_code = p_error_code;
  end if;

  return l_value;

exception when others then --- rnp 09/18/2014
  shex_exception_handler_PKG.log_error('GET_ERROR_PARAM_FNC',
                                       'get_error_param'||p_error_code||'- '||p_col_name,
                                       sqlcode,
                                       sqlerrm,
  'Error error_code not properly set-up in shex_error_code table...','NOSENDEMAIL');
  return (p_error_code||'- '||p_col_name);

END GET_ERROR_PARAM;

/
