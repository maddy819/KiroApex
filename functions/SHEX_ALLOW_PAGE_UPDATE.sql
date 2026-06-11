--------------------------------------------------------
--  DDL for Function SHEX_ALLOW_PAGE_UPDATE
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."SHEX_ALLOW_PAGE_UPDATE" (p_voyage in VARCHAR2, p_embark_date in DATE, p_count in NUMBER) RETURN VARCHAR2 IS
  -- p_voyage = usually P0_voyage but some pages have their own voyage item
  -- p_embark_date = embarkation date of current voy
  -- p_count = how far back we want to update (basically only Attendance will need a page update for prev voyage (voy b4 the current)
BEGIN

 declare
  dMinDate date;
  dMaxDate date;
  dEmbarkDate date;

begin
  --- get embarkation date of prev and current voyage
  select min(trunc(embark_date)), max(trunc(embark_date)) into dMinDate, dMaxDate
   from (select voyage_no, trunc(embark_date) embark_date
           from shex_voyage v
          where trunc(v.embark_date) <=  p_embark_date
            and shex_voy_status='VOY_COMPLETE'  --- rnp 04/20/2016 only include those voyages that actually cruise
          order by trunc(v.embark_date) desc)
  where rownum<=p_count;

  --- embarkation date of the p_voyage
  select trunc(embark_date) into dEmbarkDate
    from shex_voyage v
   where voyage_no=p_voyage;

  if (dEmbarkDate >= dMinDate and dEmbarkDate <= dMaxDate) or dEmbarkdate >= dMaxDate then
      return('Y');    --- allow page update
   else
      return('N');
   end if;

   exception
     when no_data_found then
       return('N');
     when others then
       return('N');

end;


END SHEX_ALLOW_PAGE_UPDATE;

/
