--------------------------------------------------------
--  DDL for Function IS_CURRENT_VOYAGE
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."IS_CURRENT_VOYAGE" (p_voyage in shex_voyage.voyage_no%type)
  RETURN boolean AS

  /*******************************************************************************
    Description : Function to return voyage status
                  Current=True Otherwise=False
    09/15/2014 Release 1.5.3 b 09152014 Initial release
    09/18/2014 Release 1.5.4 d 09182014 Added fnc description and exception handling
  *******************************************************************************/

  l_voy_status shex_voyage.current_voyage%type;

BEGIN

  select v.current_voyage into l_voy_status
    from shex_voyage v
   where voyage_no=p_voyage
    and v.current_voyage='true';

    return(true);

exception --- rnp 09/18/2014
 when too_many_rows then
  shex_exception_handler_PKG.log_error('IS_CURRENT_VOYAGE_FNC',
                                       'is_current_voyage'||p_voyage,
                                       sqlcode,
                                       sqlerrm,
                                       'Error there are more than 1 active voyage in shex_voyage table...','NOSENDEMAIL');
  return(false);
  --raise_application_error(-20000, 'More than 1 active voyage in shex_voyage table');

 when no_data_found then --- future voyage
  return(false);

 when others then
  shex_exception_handler_PKG.log_error('IS_CURRENT_VOYAGE_FNC',
                                       'is_current_voyage'||p_voyage,
                                       sqlcode,
                                       sqlerrm,
  'Error unknown error in is_current_voyage fnc ...','NOSENDEMAIL');
  return(false);
end;

/
