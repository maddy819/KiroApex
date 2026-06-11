--------------------------------------------------------
--  DDL for Procedure RETRY_POST_CHARGES
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "SBSAPEX"."RETRY_POST_CHARGES" AS

  /*******************************************************************************
    Author : Patrick Bélanger, Insum Solutions
    Date : 02/14/2014
    Description : Procedure that retries to send every bookings that have failed
                  to be posted to Shipstar.  Called from a dbms_scheduler job.

    06/20/2014 Release v.1.2.1 This procedure is only for Prereserved Transactions. Onboard excluded.
                               Only <> 0 amounts are to be selected and submitted.
    07/10/2014 Release v.1.2.2 Updated to include "for update no wait" and log posting info. into shex_voyage.
                               Procedure was also added to shex_get_ss_data_pkg.main_upload job schedule
    08/17/2014
    Patrick Bélanger, Insum Solutions
    Simplified to use new post procedure

    08/22/2014
    Patrick Bélanger, Insum Solutions
    Added new posting count
  *******************************************************************************/

  l_voyage_no          shex_voyage.voyage_no%type;
  l_start_dt           date := sysdate;
  l_post_success_count number;
  l_post_fail_count    number;

  FUNCTION get_posted_count (p_voyage_no in shex_voyage.voyage_no%type,
                             p_post_flag in shex_post_return_code.post_flag%type)
  RETURN NUMBER AS
    l_count number;
  BEGIN
    select count(*)
      into l_count
      from shex_tour_sales_dtl tsd,
           shex_tour_sales_hdr tsh,
           shex_tourmstr_dtl tmd,
           shex_post_return_code prc
     where tsh.sales_pk = tsd.sales_pk
       and tmd.tour_dtl_pk = tsh.tour_dtl_pk
       and tmd.voyage_no = p_voyage_no
       and prc.return_code = tsd.post_resp_code
       and prc.post_flag = p_post_flag;

    return l_count;
  END get_posted_count;

BEGIN

  select voyage_no
    into l_voyage_no
    from shex_voyage
   where current_voyage = 'true';

  -- loop through every posting
  -- logic to post or not is in post_sales_charges
  for i in (select tsh.sales_pk
              from shex_tour_sales_hdr tsh,
                   shex_tourmstr_dtl tmd
             where /*tsh.sales_pk = 4519655 
             and*/ tmd.tour_dtl_pk = tsh.tour_dtl_pk
               and tmd.voyage_no = l_voyage_no
               and tsh.bkng_status != 'W'
                and exists (select distinct d.sales_pk
                              from shex_tour_sales_dtl d
                             where tsh.sales_pk=d.sales_pk
                                and nvl(d.post_resp_code,9998) !=0 ) --- 9/2 team effort
             --order by tsh.sales_pk 9/2
             )
  loop

 --   shex_print_pkg.shex_ws_log('SBSAPEX', 'RETRY_POST_CHARGES', 'Going through RETRY with ' || i.sales_pk, 'Trying to post one', 'Test', -1,'Error: Others');

    shex_ws_pkg.post_sales_charges(i.sales_pk);

  end loop;

  l_post_success_count := get_posted_count(l_voyage_no, 'S');
  l_post_fail_count := get_posted_count(l_voyage_no, 'F');

  -- update voyage with latest posting info
  update shex_voyage
     set post_start_date = l_start_dt,
         post_end_date = sysdate,
         post_success_count = l_post_success_count,
         post_fail_count = l_post_fail_count
  where voyage_no = l_voyage_no;

  commit;

EXCEPTION
  when others then
    shex_print_pkg.shex_ws_log('SBSAPEX','RETRY_POST_CHARGES','SQLERRM: '||SQLERRM||' - TRACE: '||DBMS_UTILITY.FORMAT_ERROR_BACKTRACE(),null,null, -1,'Error: Others');
END RETRY_POST_CHARGES;

/
