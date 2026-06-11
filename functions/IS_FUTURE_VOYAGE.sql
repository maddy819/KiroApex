--------------------------------------------------------
--  DDL for Function IS_FUTURE_VOYAGE
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."IS_FUTURE_VOYAGE" (p_voyage in shex_voyage.voyage_no%type)
  RETURN boolean AS

  /*******************************************************************************
    Description : Function to return voyage status
                  Future=True Otherwise=False
    11/10/2014 Release 1.9  111052014 Initial release

  *******************************************************************************/

  l_voy_status shex_voyage.current_voyage%type;
  l_future_voyage_count number(1);

BEGIN

  select nvl(count(*),0)
  into l_future_voyage_count
  from shex_voyage v
  where v.shex_voy_status in ('ADVANCED_BOOKING', 'FUTURE_VOYAGE')
  and v.voyage_no = P_VOYAGE;

  If l_future_voyage_count > 0 then

    return(true);
  ELSE
    return (false);
  end if;

exception
 when too_many_rows then
  shex_exception_handler_PKG.log_error('IS_FUTURE_VOYAGE_FNC',
                                       'is_future_voyage'||p_voyage,
                                       sqlcode,
                                       sqlerrm,
                                       'Error: count error...','NOSENDEMAIL');
  return(false);


 when others then
  shex_exception_handler_PKG.log_error('IS_FUTURE_VOYAGE_FNC',
                                       'is_FUTURE_voyage'||p_voyage,
                                       sqlcode,
                                       sqlerrm,
  'Error unknown error in is_FUTURE_voyage fnc ...','NOSENDEMAIL');
  return(false);
end;

/
