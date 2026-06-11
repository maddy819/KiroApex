--------------------------------------------------------
--  DDL for Function GET_EXCEPTIONS_COUNT
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."GET_EXCEPTIONS_COUNT" 
(
  P_VOYAGE IN VARCHAR2
) RETURN VARCHAR2 AS l_param_total NUMBER;

BEGIN

select nvl(count(*),0) into l_param_total
from
(select distinct a.voyage_no,
       a.port_code,
       a.tour_subcode,
       a.tour_date,
       a.depart_time,
       a.return_time,
  a.tour_status,

       a.ticket_verbiage,
       a.ticket_type,
       a.bkng_status,
       a.pax_booking_no,
       a.paxname,
       a.payer_bkno,
       a.payername,
       a.sale_price,
       a.discount,
       a.refund_amt,
       a.net_price, a.vendor_name
from (
select v.voyage_no,
       v.port_code,
       v.tour_subcode,
       v.tour_date,
       v.depart_time,
       v.return_time,
       decode(v.tour_status,'A','Active','<span style="font-weight:bold;font-size:12;color:red">Inactive</span>') tour_status,
       v.desc_1 ticket_verbiage,
       v.ticket_type,
       v.bkng_status,
       v.pax_booking_no,
       v.participant paxname,
       v.charged_to payer_bkno,
       v.payer payername,
       nvl(v.sale_price,0) sale_price,
       nvl(v.discount,0) discount,
       nvl(v.refund_amt,0) refund_amt,
       nvl(v.net_price,0) net_price, v2.vendor_name
  from shex_sales_hdr_v v,
       shex_vendor_hdr v2
 where v.vendor_pk = v2.vendor_pk(+)
   and (v2.active='TRUE' or v2.active is null)
   and (v.sales_dload_status <> '0' or v.sales_dload_status is null)
   and (v.tour_dtl_pk in (select d.tour_dtl_pk from shex_tourmstr_hdr h, shex_tourmstr_dtl d where h.tour_hdr_pk=d.tour_hdr_pk and d.voyage_no=P_VOYAGE and d.tour_status='I')
      or v.pax_booking_no not in (select sv.booking_no from shex_all_pax_v sv where sv.voyage=P_VOYAGE)
      or v.charged_to not in (select sv.booking_no from shex_all_pax_v sv where sv.voyage=P_VOYAGE)
      or v.tour_subcode not in (select t.tour_subcode from shex_tickets t where t.voyage=P_VOYAGE  )
      )
   and v.voyage_no = P_VOYAGE

union all

select v.voyage_no,
       v.port_code,
       v.tour_subcode,
       v.tour_date,
       v.depart_time,
       v.return_time,
       decode(v.tour_status,'A','Active','<span style="font-weight:bold;font-size:12;color:red">Inactive</span>') tour_status,
       v.desc_1 ticket_verbiage,
       v.ticket_type,
       v.bkng_status,
       v.pax_booking_no,
       v.participant paxname,
       v.charged_to payer_bkno,
       v.payer payername,
       nvl(v.sale_price,0) sale_price,
       nvl(v.discount,0) discount,
       nvl(v.refund_amt,0) refund_amt,
       nvl(v.net_price,0) net_price, v2.vendor_name
  from shex_sales_hdr_v v,
       shex_vendor_hdr v2
 where v.vendor_pk = v2.vendor_pk(+)
   and (v2.active='TRUE' or v2.active is null)
   and (v.tour_dload_status <> '0' or v.tour_dload_status is null)
  -- and v.desc_1 is null
   and v.ticket_status != 'C' --ticket is not complete or no ticket
   and v.voyage_no = P_VOYAGE ) a
   group by (a.voyage_no,
       a.port_code,
       a.tour_subcode,
       a.tour_date,
       a.depart_time,
       a.return_time,
       a.tour_status,
       a.ticket_verbiage,
       a.ticket_type,
       a.bkng_status,
       a.pax_booking_no,
       a.paxname,
       a.payer_bkno,
       a.payername,
       a.sale_price,
       a.discount,
       a.refund_amt,
       a.net_price, a.vendor_name))b;

  return l_param_total;

END GET_EXCEPTIONS_COUNT;

/
