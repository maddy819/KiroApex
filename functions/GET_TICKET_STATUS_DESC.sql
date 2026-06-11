--------------------------------------------------------
--  DDL for Function GET_TICKET_STATUS_DESC
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."GET_TICKET_STATUS_DESC" (p_trn_source in shex_tour_sales_hdr.trn_source%type,    -- P-Preres, O-Onboard
                                                  p_bkng_status in shex_tour_sales_hdr.bkng_status%type,      -- B-Booked, C-Cancelled, W-Waitlisted
                                                  p_print_count in shex_tour_sales_hdr.print_count%type,      -- Null-Not printed, 0-Choose not to print, 1-Printed already
                                                  p_sales_pk in number,                                       -- Shex_tour_sales_hdr primary key
                                                  p_voyage in shex_voyage.voyage_no%type)                     -- Voyage selected
  RETURN VARCHAR2 AS

  /*******************************************************************************
    Description : Function to display ticket status
                  Ticket Status is defined based on the following fields in the shex_tour_sales_hdr
                      Reservation type - PreRes or Onboard
                      Booking status - B-Booked, C-Cancelled, W-Waitlisted
                      Print Flag - Yes or No
                  Existing combinations are saved in shex_ticket_status table
                  Called from Booking, pre-res and posting detail report page
    09/15/2014 Release 1.5.3 b 09152014 Initial release
    09/18/2014 Release 1.5.4 d 09182014 Added fnc description and exception handling
    10/02/2014 Release 1.6.1 b 10022014 return X if both posted_flag and get_count_of_posted_dtl_line are null
    05/19/2015 Release 3.3.2.b To check if ticket print status - use print_count instead of print_flag
  *******************************************************************************/

  l_status_name shex_ticket_status.status_name%type;
  l_print_count shex_tour_sales_hdr.print_count%type;  --- rnp 05/19/2015

BEGIN
  --- rnp 05/19/2015
  if p_print_count is null then  -- Not yet selected for printing
    l_print_count := -9;
  elsif p_print_count = 0  then  -- Choose not to print
    l_print_count := 0;
  else                           -- Already printed
    l_print_count := 1;
  end if;

  select st.status_name
    into l_status_name -- for display on booking, pre-res page and posting detail report
    from shex_ticket_status st
   where st.trn_source  = p_trn_source
     and st.bkng_status = p_bkng_status
  ---and st.print_flag = p_print_flag  -- rnp 05/19/2015 disabled. use print_count instead
     and nvl(st.print_count,-9) = l_print_count
     and nvl(st.posted_flag,'X')=nvl(get_count_of_posted_dtl_line(p_sales_pk, p_voyage),'X');
     ---and nvl(st.posted_flag,'X') = get_count_of_posted_dtl_line(p_sales_pk, p_voyage);   --- 10/1/2014 rnp

  return (l_status_name);

exception when others then --- rnp 09/18/2014
  shex_exception_handler_PKG.log_error('GET_TICKET_STATUS_DESC_FNC',
                                       'get_ticket_status_desc '||p_trn_source||'- '||p_bkng_status||'- '||p_print_count||'- '||get_count_of_posted_dtl_line(p_sales_pk,p_voyage),
                                       sqlcode,
                                       sqlerrm,
  'Error ticket status combination missing...','NOSENDEMAIL');
  return (p_trn_source||'- '||p_bkng_status||'- '||p_print_count||'- '||get_count_of_posted_dtl_line(p_sales_pk,p_voyage));
end;

/
