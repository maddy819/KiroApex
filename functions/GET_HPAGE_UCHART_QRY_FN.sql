--------------------------------------------------------
--  DDL for Function GET_HPAGE_UCHART_QRY_FN
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."GET_HPAGE_UCHART_QRY_FN" (P_VOYAGE IN varchar2,
                                                   P_NAME   IN varchar2)
  RETURN VARCHAR2 AS

  /*Depends on the values and generate the dynamic query*/
  l_query       varchar2(32767);
  l_bkng_status varchar2(100); --W: Waitlisted   B:Booked         C:Cancelled
  l_trtype      varchar2(100); --S: Sale         F: Full Refund   P:Partical Refund
  l_convert_num number; -- if we need to conver the negative number to positive
  v_quote       varchar2(1) := chr(39);
begin

  IF (P_NAME = 'Sales') THEN
    -- Net Sales
    l_bkng_status := v_quote || 'B' || v_quote || ',' || v_quote || 'C' ||
                     v_quote;
    l_trtype      := v_quote || 'S' || v_quote || ',' || v_quote || 'C' ||
                     v_quote || ',' || v_quote || 'F' || v_quote || ',' ||
                     v_quote || 'P' || v_quote || ',' || v_quote || 'O' ||
                     v_quote || ',' || v_quote || 'A' || v_quote; --added 'O' and 'A' on 1/9/2018
    l_convert_num := 1;

  ELSIF (P_NAME = 'Cancel') THEN
    --Cancel Booking

    l_bkng_status := v_quote || 'B' || v_quote || ',' || v_quote || 'C' ||
                     v_quote;
    l_trtype      := v_quote || 'C' || v_quote;
    l_convert_num := -1;

  ELSIF (P_NAME = 'Refund') THEN
    --Refund Booking

    l_bkng_status := v_quote || 'B' || v_quote || ',' || v_quote || 'C' ||
                     v_quote;
    l_trtype      := v_quote || 'F' || v_quote || ',' || v_quote || 'P' ||
                     v_quote;
    l_convert_num := -1;

  ELSE
    --When P_NAME is not found

    l_bkng_status := 'null';
    l_trtype      := 'null';
    l_convert_num := 1;
  END IF;

  /*main query*/
  /*lines that exclude transfer charges*/
  l_query := 'with sal as
 (select h.created_by  h_created_by,
         sd.created_by d_created_by,
         sd.sales_pk,
         sd.trtype,
         sd.amount,
         h.bkng_status, th.tour_type
    from shex_tour_sales_hdr h, shex_tourmstr_dtl t, shex_tour_sales_dtl sd, shex_tourmstr_hdr   th
   where h.trn_source =' || v_quote || 'O' || v_quote;

  l_query := l_query || ' and h.tour_dtl_pk = t.tour_dtl_pk
                          and h.sales_pk = sd.sales_pk
                          and th.tour_hdr_pk = t.tour_hdr_pk
                          and t.tour_date +100  >= sysdate
                          and t.voyage_no = ' || v_quote ||
             P_VOYAGE || v_quote;

  l_query := l_query ||
             ' and h.transfered_to_sales_pk is null
                           and h.sales_pk not in (select sh.transfered_to_sales_pk
                              from shex_tour_sales_hdr sh
                              where sh.transfered_to_sales_pk is not null) ';
  l_query := l_query || ' and h.bkng_status in (' || l_bkng_status || ' )';
  l_query := l_query || ' and sd.trtype in (' || l_trtype || ' )';
  l_query := l_query || ' and th.tour_type = ' || v_quote || 'R' || v_quote;
  l_query := l_query || ' union all   select h.created_by  h_created_by,
         sd2.created_by d_created_by,
         sd2.sales_pk,
         sd2.trtype,
         sd2.amount,
         h2.bkng_status, th2.tour_type
    from shex_tour_sales_hdr h, shex_tourmstr_dtl t2, shex_tour_sales_dtl sd2, shex_tourmstr_hdr  th2, shex_tour_sales_hdr h2
   where h2.trn_source =' || v_quote || 'O' || v_quote; --h2 is the new line

  l_query := l_query || ' and h2.tour_dtl_pk = t2.tour_dtl_pk
                          and h2.sales_pk = sd2.sales_pk
                          and th2.tour_hdr_pk = t2.tour_hdr_pk
                          and t2.tour_date +100  >= sysdate
                          and t2.voyage_no = ' || v_quote ||
             P_VOYAGE || v_quote;

  l_query := l_query ||
             ' and h.transfered_to_sales_pk is not null
                           and h.transfered_to_sales_pk = h2.sales_pk ';
  l_query := l_query || ' and h.bkng_status in (' || l_bkng_status || ' )'; --('B', 'C')
  l_query := l_query || ' and sd2.trtype in (' || l_trtype || ' )';
  l_query := l_query || ' and th2.tour_type = ' || v_quote || 'R' ||
             v_quote || ' )';

  --07212015 LC decode name for display purpose. want to display self booking at the end of the chart
  l_query := l_query || 'select null link, decode(a.username, ' || v_quote ||
             'TOUR1' || v_quote || ',' || v_quote || 'Tour 1' || v_quote || ',' ||
             v_quote || 'TOUR2' || v_quote || ',' || v_quote || 'Tour 2' ||
             v_quote || ',' || v_quote || 'TOUR3' || v_quote || ',' ||
             v_quote || 'Tour 3' || v_quote || ',' || v_quote || 'TOUR4' ||
             v_quote || ',' || v_quote || 'Tour 4' || v_quote || ',' ||
             v_quote || 'TOUR5' || v_quote || ',' || v_quote || 'Tour 5' ||  v_quote || ',' ||
             v_quote || 'TOUR6' || v_quote || ',' || v_quote || 'Tour 6' ||
             v_quote || ',' || v_quote || 'self' || v_quote ||
             ') label, nvl(sum(sal.amount), 0) * ' || l_convert_num || '"' ||
             P_NAME || '"';
  l_query := l_query ||
             ' from (select u.username from axam_users u where u.in_use = ' ||
             v_quote || 'Y' || v_quote;
  l_query := l_query || 'and u.ship_code = ' || 'get_param(' || v_quote ||
             'SHIP_RESCODE' || v_quote || ')' || 'order by first_name asc)' /*09042014 LC:Ship Specific users*/
             || ' a, sal ';
  l_query := l_query || ' where a.username = sal.h_created_by(+) ';
  l_query := l_query || '  group by a.username order by 2 asc;';

  return l_query;
exception
  when no_data_found or too_many_rows then
    return(null);
end;

/
