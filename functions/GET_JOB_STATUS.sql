--------------------------------------------------------
--  DDL for Function GET_JOB_STATUS
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."GET_JOB_STATUS" (pOwner in VARCHAR2, pJobName in VARCHAR2)
   RETURN VARCHAR2 IS

 cJobStatus varchar2(100);

 --- Check if job is enabled or disabled

BEGIN

  --- check job's status
  select enabled into cJobStatus
    from all_scheduler_jobs
   where owner=pOwner
     and job_name=pJobName;

   if upper(cJobStatus) = 'TRUE' then
     return('Enabled');
   else
     return('Disabled');
   end if;

 exception
    when no_data_found then
      return(pJobName ||' does not exists');
    when others then
     return('Unknown Error '||sqlcode||' '||sqlerrm);

END GET_JOB_STATUS;

/
