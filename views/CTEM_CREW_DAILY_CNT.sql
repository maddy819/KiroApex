--------------------------------------------------------
--  DDL for View CTEM_CREW_DAILY_CNT
--------------------------------------------------------

  CREATE OR REPLACE FORCE EDITIONABLE VIEW "SBSAPEX"."CTEM_CREW_DAILY_CNT" ("VOYAGE_NO", "EMBARKDATE", "DISEMBARKDATE", "VOY_DAY_DATE", "VOYAGE_DAY", "CREW_CNT_EMB", "CREW_CNT_DIS", "RUNNING_TOTAL_CREW_EMB", "RUNNING_TOTAL_CREW_DIS") AS 
  with crew_emb as (select voyage_no,  trunc(embark_date) voy_date, count(*) crew_cnt_emb
                     from account@shipstar acc
                    where acc.pax_status in ('X', 'Y', 'E')
                      and acc.cat ='S'
                    group by voyage_no,  trunc(embark_date)),
     crew_dis as (select voyage_no,  trunc(disembark_date) voy_date, count(*) crew_cnt_dis
                     from account@shipstar acc
                    where acc.pax_status in ('X', 'Y', 'E')
                      and acc.birth_date is not null
                      and acc.cat ='S'
                    group by voyage_no,  trunc(disembark_date))
  select v.voyage_no,
         trunc(v.embark_date) embarkdate,
         trunc(v.disembark_date) disembarkdate,
         trunc(i.voyage_day_date) voy_day_date,
         i.voyage_day,
         nvl(crew_cnt_emb,0) crew_cnt_emb,
         nvl(crew_cnt_dis,0) crew_cnt_dis,
         sum(nvl(crew_cnt_emb,0) ) OVER (PARTITION BY v.voyage_no order by  i.voyage_day_date) running_total_crew_emb,
         sum(nvl(crew_cnt_dis,0) ) OVER (PARTITION BY v.voyage_no order by  i.voyage_day_date) running_total_crew_dis
    from voyage_itinerary@shipstar i,
         voyage@shipstar v,
         crew_emb f,
         crew_dis g
   where v.voyage_no=i.voyage_no(+)
     and i.voyage_no=f.voyage_no(+)
     and i.voyage_no=g.voyage_no(+)
     and trunc(i.voyage_day_date)=f.voy_date(+)
     and trunc(i.voyage_day_date)=g.voy_date(+)
     order by voyage_no, voyage_day
;
