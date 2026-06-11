--------------------------------------------------------
--  DDL for Procedure RUN_JOB_BACKGROUND
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "SBSAPEX"."RUN_JOB_BACKGROUND" (p_command in varchar2) is
  v_job_name varchar2(250);
begin
  v_job_name := 'RUN_JOB_BACK_'||to_char(sysdate,'yyyymmddhh24miss');
  begin
    dbms_scheduler.create_job(
      job_name=>v_job_name,
      job_type=>'plsql_block',
      job_action=>p_command,
      enabled=>true,
      auto_drop => TRUE);
  end;

exception
  when others then
    shex_exception_handler_PKG.log_error('RUN_JOB_BACKGROUND',
                                       'RUN_JOB_BACKGROUND',
                                       sqlcode,
                                       sqlerrm,
  'Error submitting background job '||sqlerrm,'NOSENDEMAIL');
end run_job_background;

/
