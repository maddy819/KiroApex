--------------------------------------------------------
--  DDL for View SHEX_SALES_V2
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."SHEX_SALES_V2" ("MAX_REQUIRED", "SHIP_CODE", "VOYAGE_NO", "TOUR_HDR_PK", "PORT_CODE", "PORTNAME", "TOUR_DATE", "TOUR_DTL_PK", "TOUR_SUBCODE", "TOUR_SHT_DESC", "DEPART_TIME", "RETURN_TIME", "DEPART_DATE", "RETURN_DATE", "ADULTCNT", "CHILDCNT", "ADULT_TIKSOLD", "CHILD_TIKSOLD", "ADULT_COST", "CHILD_COST", "ADULT_BREAKAGE", "CHILD_BREAKAGE", "ACTUAL_ADULT_ATTD", "ACTUAL_CHILD_ATTD", "ACTUAL_ESCORT_ATTD", "TOUR_TYPE", "TOUR_STATUS", "WLISTCNT", "VENDOR_CODE", "VENDOR_NAME", "ACTIVE", "PROMO_TOUR_FLAG", "PROMO_DISCOUNT", "FOCUS_SALES_ORDER") AS 
  select d.max_required,
       d.ship_code,
       d.voyage_no,
       h.tour_hdr_pk,
       h.port_code,
       h.portname,
       d.tour_date,
       d.tour_dtl_pk,
       d.tour_subcode,
       h.tour_sht_desc,
       d.depart_time,
       d.return_time,
       d.depart_date,
       d.return_date,
       /*--s.adultcnt,
       --s.childcnt,*/
       s.final_adultcount adultcnt,
       s.final_childcount childcnt,
       /*--s.adultcnt_return,
       --s.childcnt_return,*/
       s.adult_tiksold,
       s.child_tiksold,
       d.adult_cost,
       d.child_cost,
       d.adult_breakage,
       d.child_breakage,
       d.actual_adult_attd,
       d.actual_child_attd,
       d.actual_escort_attd,
       h.tour_type,
       d.tour_status,
       w.wlistcnt,
       vh.vendor_code,
       vh.vendor_name,
       vh.active,
			 d.promo_tour_flag, d.promo_discount, d.focus_sales_order --- rnp 2/11/2025
  from shex_tourmstr_hdr h,
       shex_tourmstr_dtl d,
       shex_vendor_hdr vh,
(select  ac.tour_dtl_pk,
       ac.adultcnt,
       ac.adult_tiksold,
       ac.childcnt,
       ac.child_tiksold,
       acr.adultcnt_return,
       acr.childcnt_return,
      (ac.adultcnt - nvl(acr.adultcnt_return,0) ) final_adultcount,
      (ac.childcnt -nvl(acr.childcnt_return,0) ) final_childcount
from
/*--adult sold*/
(select a.tour_dtl_pk,
       a.adultcnt,
       a.adult_tiksold,
       c.childcnt,
       c.child_tiksold
  from (select sh.tour_dtl_pk,
               decode(sh.ticket_type, 'A', nvl(count(*), 0)) adultcnt,
               decode(sh.ticket_type, 'A', sum(nvl(sh.net_price, 0))) adult_tiksold,
               ' ' childcnt,
               '' child_tiksold
          from shex_tour_sales_hdr sh
         where sh.bkng_status not in ('C', 'W')
           and sh.ticket_type = 'A'
         group by sh.tour_dtl_pk, ticket_type) a,
   /*--child sold*/
       (select sh.tour_dtl_pk,
               ' ' adultcnt,
               ' ' adult_tiksold,
               decode(sh.ticket_type, 'C', nvl(count(*), 0)) childcnt,
               decode(sh.ticket_type, 'C', sum(nvl(sh.net_price, 0))) child_tiksold
          from shex_tour_sales_hdr sh
         where sh.bkng_status not in ('C', 'W')
           and sh.ticket_type = 'C'
         group by sh.tour_dtl_pk, ticket_type) c
		 where a.tour_dtl_pk = c.tour_dtl_pk(+)) ac,
 (select a.tour_dtl_pk, a.adultcnt_return, c.childcnt_return
from
/*--adult total refund count*/
(select sh.tour_dtl_pk,
                       nvl(count(*), 0)adultcnt_return
                    /*   decode(sh.ticket_type, 'C', nvl(count(*), 0)) childcnt_return*/
                  from shex_tour_sales_hdr sh
                 where sh.bkng_status not in ('C', 'W')
                   and sales_pk in (select d.sales_pk
                                      from shex_tour_sales_dtl d
                                     where d.trtype = 'S')
                   and sh.net_price = 0
                     and sh.ticket_type = 'A'
                 group by sh.tour_dtl_pk)a,
                 /*--child total refund count*/
        ( select sh.tour_dtl_pk,
                       nvl(count(*), 0)childcnt_return
                  from shex_tour_sales_hdr sh
                 where sh.bkng_status not in ('C', 'W')
                   and sales_pk in (select d.sales_pk
                                      from shex_tour_sales_dtl d
                                     where d.trtype = 'S')
                   and sh.net_price = 0
                   and sh.ticket_type = 'C'
                 group by sh.tour_dtl_pk)c
                 where a.tour_dtl_pk = c.tour_dtl_pk(+))acr
where ac.tour_dtl_pk =  acr.tour_dtl_pk  (+))s,
 (select sh.tour_dtl_pk,
               nvl(count(*), 0) wlistcnt
          from shex_tour_sales_hdr sh
         where sh.bkng_status ='W'
      group by sh.tour_dtl_pk) w
 where d.tour_hdr_pk=h.tour_hdr_pk
   and d.tour_dtl_pk = s.tour_dtl_pk
   and d.vendor_pk=vh.vendor_pk(+)
   and d.tour_dtl_pk = w.tour_dtl_pk(+)
   and (vh.active='TRUE' or vh.active is null)

;
