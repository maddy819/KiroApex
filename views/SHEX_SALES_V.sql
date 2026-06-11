--------------------------------------------------------
--  DDL for View SHEX_SALES_V
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."SHEX_SALES_V" ("MAX_REQUIRED", "SHIP_CODE", "VOYAGE_NO", "TOUR_HDR_PK", "PORT_CODE", "PORTNAME", "TOUR_DATE", "TOUR_DTL_PK", "TOUR_SUBCODE", "TOUR_SHT_DESC", "DEPART_TIME", "RETURN_TIME", "DEPART_DATE", "RETURN_DATE", "ADULTCNT", "CHILDCNT", "ADULT_TIKSOLD", "CHILD_TIKSOLD", "ADULT_COST", "CHILD_COST", "ADULT_BREAKAGE", "CHILD_BREAKAGE", "ACTUAL_ADULT_ATTD", "ACTUAL_CHILD_ATTD", "ACTUAL_ESCORT_ATTD", "TOUR_TYPE", "TOUR_STATUS", "WLISTCNT", "VENDOR_CODE", "VENDOR_NAME", "ACTIVE", "VENDOR_PK", "DISPATCH_COLOR_PK", "DISPATCH_COMMENTS", "PROMO_TOUR_FLAG", "PROMO_DISCOUNT", "FOCUS_SALES_ORDER") AS 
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
       s.adultcnt,
       s.childcnt,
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
       vh.vendor_pk,d.dispatch_color_pk, d.dispatch_comments,
			 d.promo_tour_flag,d.promo_discount,d.focus_sales_order --- rnp 2/11/2025
  from shex_tourmstr_hdr h,
       shex_tourmstr_dtl d,
       shex_vendor_hdr vh,
       (select a.tour_dtl_pk,
                      sum(a.adultcnt) adultcnt, --aSold,
                      sum(a.childcnt) childcnt, --cSold,
                      sum(a.adult_tiksold) adult_tiksold,
                      sum(a.child_tiksold) child_tiksold
                 from (select sh.tour_dtl_pk,
                              decode(sh.ticket_type, 'A', nvl(count(*), 0)) adultcnt,
                              decode(sh.ticket_type, 'C', nvl(count(*), 0)) childcnt,
                              decode(sh.ticket_type, 'A', sum(nvl(sh.net_price, 0))) adult_tiksold,
                              decode(sh.ticket_type, 'C', sum(nvl(sh.net_price, 0))) child_tiksold
                         from shex_tour_sales_hdr sh
                        where sh.bkng_status = 'B'
                        group by sh.tour_dtl_pk, ticket_type) a
                 group by a.tour_dtl_pk) s,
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
