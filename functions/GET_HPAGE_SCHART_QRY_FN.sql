--------------------------------------------------------
--  DDL for Function GET_HPAGE_SCHART_QRY_FN
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."GET_HPAGE_SCHART_QRY_FN" (P_VOYAGE IN varchar2,
                                                   P_TYPE   IN varchar2,
                                                   P_NAME   IN varchar2,
                                                   P_VALUE  in varchar2 Default 'CHART')
  RETURN VARCHAR2 AS
  /*Depends on the values and generate the dynamic query for the Target and Current Sales Chart on Home Page*/

  l_query       varchar2(32767);
  l_bkng_status varchar2(100); --W: Waitlisted   B:Booked         C:Cancelled
  l_trtype      varchar2(100); --S: Sale         F: Full Refund   P:Partical Refund
  l_trn_source  varchar2(100); --P: PreReserved  O:OnBoard
  l_convert_num number; -- if we need to conver the negative number to positive
  l_post_msg    varchar2(100);
  v_quote       varchar2(1) := chr(39);
  -- l_RSD          varchar2(100); --
  -- l_future_voyage_count number(1);

begin

  /* select nvl(count(*),0)
  into l_future_voyage_count
  from shex_voyage v
  where v.shex_voy_status in ('ADVANCED_BOOKING', 'FUTURE_VOYAGE')
  and v.voyage_no = P_VOYAGE; */

  IF (P_NAME = 'PreR') THEN
    -- Pre Reservation
    l_trn_source  := v_quote || 'P' || v_quote;
    l_bkng_status := v_quote || 'B' || v_quote || ',' || v_quote || 'C' ||
                     v_quote;
    l_trtype      := v_quote || 'S' || v_quote;
    l_post_msg    := ' like ' || v_quote || '%Accepted%' || v_quote ||
                     ' or d.post_resp_msg like ' || v_quote ||
                     '%Simulated Post Return%' || v_quote || ')';
    l_convert_num := 1;

  ELSIF (P_NAME = 'OnBoard') THEN
    --OnBoard Booking
    l_trn_source  := v_quote || 'O' || v_quote;
    l_bkng_status := v_quote || 'B' || v_quote || ',' || v_quote || 'C' ||
                     v_quote;
    l_trtype      := v_quote || 'S' || v_quote;
    l_post_msg    := ' like ' || v_quote || '%Accepted%' || v_quote ||
                     ' or d.post_resp_msg like ' || v_quote ||
                     '%Simulated Post Return%' || v_quote || ')';
    l_convert_num := 1;

  ELSIF (P_NAME = 'Cancel') THEN
    --Cancel Booking
    l_trn_source  := v_quote || 'P' || v_quote || ',' || v_quote || 'O' ||
                     v_quote;
    l_bkng_status := v_quote || 'C' || v_quote;
    l_trtype      := v_quote || 'C' || v_quote;
    l_post_msg    := ' like ' || v_quote || '%Accepted%' || v_quote ||
                     ' or d.post_resp_msg like ' || v_quote ||
                     '%Simulated Post Return%' || v_quote || ')';
    l_convert_num := -1;

  ELSIF (P_NAME = 'Refund') THEN
    --Refund Booking
    l_trn_source  := v_quote || 'P' || v_quote || ',' || v_quote || 'O' ||
                     v_quote;
    l_bkng_status := v_quote || 'B' || v_quote || ',' || v_quote || 'C' ||
                     v_quote; -- 09122017 LC ticket status can be cancelled as well
    l_trtype      := v_quote || 'F' || v_quote || ',' || v_quote || 'P' ||
                     v_quote;
    l_post_msg    := ' like ' || v_quote || '%Accepted%' || v_quote ||
                     ' or d.post_resp_msg like ' || v_quote ||
                     '%Simulated Post Return%' || v_quote || ')';
    l_convert_num := -1;

  ELSIF (P_NAME = 'Adj') THEN
    --Refund Booking
    l_trn_source  := v_quote || 'P' || v_quote || ',' || v_quote || 'O' ||
                     v_quote;
    l_bkng_status := v_quote || 'B' || v_quote || ',' || v_quote || 'C' ||
                     v_quote; -- 09122017 LC ticket status can be cancelled as well
    l_trtype      := v_quote || 'A' || v_quote;
    l_post_msg    := ' like ' || v_quote || '%Accepted%' || v_quote ||
                     ' or d.post_resp_msg like ' || v_quote ||
                     '%Simulated Post Return%' || v_quote || ')';
    l_convert_num := -1;

  ELSIF (P_NAME = 'NetSales' /*or  P_NAME = 'RSD'*/
        ) THEN
    --10312017 LC
    --NetSales
    l_trn_source  := v_quote || 'P' || v_quote || ',' || v_quote || 'O' ||
                     v_quote;
    l_bkng_status := v_quote || 'B' || v_quote || ',' || v_quote || 'C' ||
                     v_quote;
    l_trtype      := v_quote || 'S' || v_quote || ',' || v_quote || 'C' ||
                     v_quote || ',' || v_quote || 'F' || v_quote || ',' ||
                     v_quote || 'P' || v_quote || ',' || v_quote || 'A' ||
                     v_quote || ',' || v_quote || 'O' || v_quote; --added 'O' on 1/9/2018
    l_post_msg    := ' like ' || v_quote || '%Accepted%' || v_quote ||
                     ' or d.post_resp_msg like ' || v_quote ||
                     '%Simulated Post Return%' || v_quote || ')';
    l_convert_num := 1;

    /* ELSIF (P_NAME = 'RSD') THEN
    --NetSales for RSD
    l_trn_source  := v_quote || 'P' || v_quote || ',' || v_quote || 'O' ||
                     v_quote;
    l_bkng_status := v_quote || 'B' || v_quote || ',' || v_quote || 'C' ||
                     v_quote;
    l_trtype      := v_quote || 'S' || v_quote || ',' || v_quote || 'C' ||
                     v_quote || ',' || v_quote || 'F' || v_quote || ',' ||
                     v_quote || 'P' || v_quote || v_quote || 'A' || v_quote;
    l_post_msg    :=  ' like ' || v_quote || '%Accepted%' || v_quote || ' or d.post_resp_msg like ' || v_quote ||'%Simulated Post Return%' || v_quote ||')' ;
    l_convert_num := 1; */

  ELSIF (P_NAME = 'Waitlist') THEN
    --Waitlisted
    l_trn_source  := v_quote || 'P' || v_quote || ',' || v_quote || 'O' ||
                     v_quote;
    l_bkng_status := v_quote || 'W' || v_quote;
    l_trtype      := v_quote || 'S' || v_quote;
    l_post_msg    := ' is null)';
    l_convert_num := 1;

  ELSE
    --When P_NAME is not found
    l_trn_source  := 'null';
    l_bkng_status := 'null';
    l_trtype      := 'null';
    l_post_msg    := 'null';
    l_convert_num := 1;
  END IF;

  /*main query*/
  IF P_VALUE = 'CHART' THEN
    l_query := 'select null link, ' || v_quote || P_TYPE || v_quote ||
               ',nvl(sum(nvl(d.amount, 0)),0)*' || l_convert_num || ' "' ||
               P_NAME || '" ';
  ELSE
    l_query := 'select nvl(sum(nvl(d.amount, 0)),0)*' || l_convert_num || ' "' ||
               P_NAME || '" ';
  END IF;
  l_query := l_query || ' from shex_tour_sales_hdr s,
                        shex_tour_sales_dtl d,
                        shex_tourmstr_dtl   t,
                        shex_tourmstr_hdr   h
                  where d.sales_pk = s.sales_pk
                    and s.tour_dtl_pk = t.tour_dtl_pk
                    and h.tour_hdr_pk = t.tour_hdr_pk
                    and t.tour_date +100  >= sysdate
                    and t.voyage_no =';
  l_query := l_query || v_quote || P_VOYAGE || v_quote;

  l_query := l_query || ' and s.trn_source in  (' || l_trn_source || ') ';
  l_query := l_query || ' and s.bkng_status in (' || l_bkng_status || ') ';
  l_query := l_query || ' and d.trtype in      (' || l_trtype || ') ';
  l_query := l_query || ' and h.tour_type = ' || v_quote || 'R' || v_quote; --only consider regular tours
  -- l_query := l_query || ' and get_posting_flag (d.sales_dtl_pk)  = ' ||v_quote || 'S' ||v_quote; -- filter out the ones that have posted
  --if it is a future voyage, we ignore posting status
  --If l_future_voyage_count = 0 THEN --if it is a future voyage, ignore posting message

  IF not is_future_voyage(p_voyage) THEN
    --11102014

    l_query := l_query || 'and (d.post_resp_msg  ' || l_post_msg; -- filter out the ones that have posted
  END IF;
  IF (P_NAME = 'RSD') THEN
    l_query := l_query || ' and h.port_code = ' || v_quote || 'RSD' ||
               v_quote;
  END IF;

  IF (P_NAME = 'NetSales') THEN
    l_query := l_query /*||  ' and h.port_code != ' || v_quote || 'RSD' || v_quote*/
     ; --10312017 LC removed RSD
  ENd IF;
  IF P_VALUE = 'CHART' THEN
    l_query := l_query || ' order by 2';
  ELSE
    l_query := l_query;
  END IF;

  return l_query;
exception
  when no_data_found or too_many_rows then
    return(null);
end;

/
