--------------------------------------------------------
--  DDL for View CTEM_SS_PAXCNT_V
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."CTEM_SS_PAXCNT_V" ("VOYAGE_NO", "FIRST_DAY_PAX_CNT", "EMBARKDATE", "VOY_DAY_DATE", "VOYAGE_DAY", "CNT_EMB", "CNT_DIS", "REM_PAX", "RUNNING_TOTAL") AS 
  with pax_emb as (select voyage, trunc(embarkdate) voy_date, count(*) cnt_emb
                     from shex_pax_list
                    --where voyage='M907'
                    group by voyage, trunc(embarkdate)),
     pax_dis as (select voyage, trunc(disembarkdate) voy_date, count(*) cnt_dis
                     from shex_pax_list
                    --where voyage='M907'
                    group by voyage, trunc(disembarkdate)),
     pax_cnt as (select voyage, min(voy_date) voy_date, first_day_pax_cnt
                 from (select voyage, trunc(embarkdate) voy_date, count(*) first_day_pax_cnt
                         from shex_pax_list
                        --where voyage='M907'
                     group by voyage, trunc(embarkdate)
                     order by trunc(embarkdate))
                group by voyage, first_day_pax_cnt)
  select v.voyage_no,
         nvl(first_day_pax_cnt,0) first_day_pax_cnt,
         trunc(v.embark_date) embarkdate,
         trunc(i.voyage_day_date) voy_day_date,
         i.voyage_day,
         nvl(cnt_emb,0) cnt_emb,
         nvl(cnt_dis,0) cnt_dis,
         nvl(cnt_emb,0) - nvl(cnt_dis,0) rem_pax,
         sum(nvl(cnt_emb,0) - nvl(cnt_dis,0)) OVER (PARTITION BY v.voyage_no order by  i.voyage_day_date) running_total
    from shex_voy_itinerary i,
         shex_voyage v,
         pax_emb e,
         pax_dis d,
         pax_cnt c
   where v.voyage_no=i.voyage_no(+)
     and i.voyage_no=e.voyage(+)
     and i.voyage_no=d.voyage(+)
     and i.voyage_no=c.voyage(+)
     ---and v.voyage_no='M907'
     and trunc(i.voyage_day_date)=e.voy_date(+)
     and trunc(i.voyage_day_date)=d.voy_date(+)
;
