--------------------------------------------------------
--  DDL for View CTEM_PAX_DAILY_CNT
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."CTEM_PAX_DAILY_CNT" ("VOYAGE_NO", "EMBARKDATE", "DISEMBARKDATE", "VOY_DAY_DATE", "VOYAGE_DAY", "PAX_CNT_EMB", "PAX_CNT_DIS", "RUNNING_TOTAL_PAX_EMB", "RUNNING_TOTAL_PAX_DIS") AS 
  with pax_emb as (select voyage_no,  trunc(embark_date) voy_date, count(*) cnt_emb
                     from account@shipstar acc
                    where acc.pax_status in ('X', 'Y', 'E')
                      and acc.cat ='P'
                    group by voyage_no,  trunc(embark_date)),
     pax_dis as (select voyage_no,  trunc(disembark_date) voy_date, count(*) cnt_dis
                     from account@shipstar acc
                    where acc.pax_status in ('X', 'Y', 'E')
                      and acc.cat ='P'
                    group by voyage_no,  trunc(disembark_date))
  select v.voyage_no,
         trunc(v.embark_date) embarkdate,
         trunc(v.disembark_date) disembarkdate,
         trunc(i.voyage_day_date) voy_day_date,
         i.voyage_day,
         nvl(cnt_emb,0) pax_cnt_emb,
         nvl(cnt_dis,0) pax_cnt_dis,
         sum(nvl(cnt_emb,0) ) OVER (PARTITION BY v.voyage_no order by  i.voyage_day_date) running_total_pax_emb,
         sum(nvl(cnt_dis,0) ) OVER (PARTITION BY v.voyage_no order by  i.voyage_day_date) running_total_pax_dis
    from voyage_itinerary@shipstar i,
         voyage@shipstar v,
         pax_emb e,
         pax_dis d
   where v.voyage_no=i.voyage_no(+)
     and i.voyage_no=e.voyage_no(+)
     and i.voyage_no=d.voyage_no(+)
     and trunc(i.voyage_day_date)=e.voy_date(+)
     and trunc(i.voyage_day_date)=d.voy_date(+)
    order by voyage_no, voyage_day
;
