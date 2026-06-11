--------------------------------------------------------
--  DDL for Function GET_JOB_STATE
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."GET_JOB_STATE" (pOwner in VARCHAR2, pJobName in VARCHAR2)
   RETURN VARCHAR2 IS

 ncnt number;

BEGIN
 --- Check if job is currently running or not
  select count(*) into nCnt
    from all_scheduler_running_jobs
   where owner=pOwner
     and job_name=pJobName;

   if nvl(nCnt,0)  = 0 then
     return(pJobName ||' job is not running');  --- not running
   else
     return('Y');  --- job is currently running
   end if;

 exception
    when no_data_found then
      return(pJobName ||' job is not running');
    when others then
     return('Unknown Error '||sqlcode||' '||sqlerrm);

END GET_JOB_STATE;

/
