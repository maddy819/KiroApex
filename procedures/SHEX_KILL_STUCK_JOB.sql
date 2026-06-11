--------------------------------------------------------
--  DDL for Procedure SHEX_KILL_STUCK_JOB
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "SBSAPEX"."SHEX_KILL_STUCK_JOB" AS
  l_job_name VARCHAR2(100) := 'HOURLY SHIPSTAR REFRESH';
  l_to_email VARCHAR2(100) := 'xplore@princesscruises.com';
  l_running_minutes NUMBER := 0.0;
  l_message CLOB;

  /*******************************************************************************
    Author : MG
    Date : 05/30/2018
    Description : Procedure kills the stuck session of hourly shipstar refresh and daily shipstar refresh job.
                  Called from a dbms_scheduler job.
    Version: v0.2 05/05/2018
      -- Modified job_running_time query with scheduler log details
      -- Added information for sid, serial# find_stuck_job_kill_session
      -- Removed warning emails for more than 5 and 10mins in send_notifications
    Version: v0.3 06/07/2018
      -- Modified job_running_time query with SYSTIMESTAMP and user_scheduler_jobs
      -- Added warning emails for BETWEEN 0 AND 55 and > 55 Sec in send_notifications
      -- In Main block added new conditions for 0 AND 55 and > 55 secs
    v2.0 added function to check if turnaround day and with minutes shown JL
    v3.0 use mail package to simplify notification, local vars 20180703 JL
    v3.5 20180703 include session id and serial# in all emails JL
    v4.x 20180801 call kill procedure, skip ended sessions JL
  *******************************************************************************/

  -- to fetch difference between last start date and current date
  FUNCTION job_running_time RETURN NUMBER AS
    l_run_minutes NUMBER;
  BEGIN
    SELECT EXTRACT(SECOND FROM(SYSTIMESTAMP - last_start_date)) / 60 +
           EXTRACT(MINUTE FROM(SYSTIMESTAMP - last_start_date)) +
           EXTRACT(HOUR FROM(SYSTIMESTAMP - last_start_date)) * 60 +
           EXTRACT(DAY FROM(SYSTIMESTAMP - last_start_date)) * 24 * 60
      INTO l_run_minutes
      FROM user_scheduler_jobs
     WHERE job_name = l_job_name
       AND state = 'RUNNING';

    RETURN ROUND(l_run_minutes, 1);
  EXCEPTION
    WHEN OTHERS THEN
      l_run_minutes := 0.0;
      RETURN l_run_minutes;
  END job_running_time;

  FUNCTION xplore_shipstar_data(p_in_msg_from VARCHAR2, i_qry VARCHAR2) RETURN CLOB AS
    l_result  CLOB;

    l_ctx DBMS_XMLGEN.CTXHANDLE;
    l_xsl XMLTYPE := XMLTYPE('
    <xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
      <xsl:output method="html"/>
      <xsl:template match="/ROWSET">
      Voyage Status: ' ||  p_in_msg_from || ':<br/>
      <table border="1" style="border-collapse:collapse;">
        <tr style="background:#8DB3E2">
         <xsl:for-each select="ROW[1]/*">
         <td style="padding:4px;"><p><b><xsl:value-of select="name()"/></b></p></td>
         </xsl:for-each>
         <xsl:apply-templates/>
        </tr>
      </table> <br/>
      </xsl:template>
      <xsl:template match="ROW">
        <tr><xsl:apply-templates/></tr>
      </xsl:template>
      <xsl:template match="ROW/*">
        <td style="padding:4px;"><p><xsl:value-of select="."/></p></td>
      </xsl:template>
    </xsl:stylesheet>');
  BEGIN
    l_ctx := DBMS_XMLGEN.NEWCONTEXT(i_qry);
    DBMS_XMLGEN.SETBINDVALUE(l_ctx, 'ship_code', get_param('SHIP_RESCODE'));
    DBMS_XMLGEN.SETNULLHANDLING(l_ctx, DBMS_XMLGEN.EMPTY_TAG);
    DBMS_XMLGEN.SETXSLT(l_ctx, l_xsl);

    l_result := DBMS_XMLGEN.GETXML(l_ctx);
    DBMS_XMLGEN.CLOSECONTEXT(l_ctx);
    RETURN l_result;
  END xplore_shipstar_data;

  FUNCTION prepare_message RETURN CLOB AS
    l_message CLOB;
    l_qry     VARCHAR2(2000);
  BEGIN
    l_qry := q'[
      SELECT
        voyage_no,
        shex_voy_status,
        eoc_status
      FROM shex_voyage
      WHERE ship_code = :ship_code
      AND current_voyage = 'true']';

    l_message := xplore_shipstar_data('XPlore: ', l_qry);

    l_qry := q'[
      SELECT
        voyage_no,
        eoc_status
      FROM voyage@shipstar
      WHERE ship_code = :ship_code
      AND is_current_voyage = 1]';

    l_message := l_message || xplore_shipstar_data('Ship Star: ', l_qry);
    RETURN l_message;
  END prepare_message;

  FUNCTION Xplore_ShipSar_Voyage_in_Sync RETURN Boolean AS
    l_Voyage_Xplore   VARCHAR2(10) := NULL;
    l_Voyage_ShipStar VARCHAR2(10) := NULL;
  BEGIN
    SELECT voyage_no
      into l_Voyage_Xplore
      FROM shex_voyage
     WHERE ship_code = ship_code
       AND current_voyage = 'true';

    SELECT voyage_no
      into l_Voyage_ShipStar
      FROM voyage@shipstar
     WHERE ship_code = ship_code
       AND is_current_voyage = 1;

    IF upper(TRIM(l_Voyage_Xplore)) = upper(TRIM(l_Voyage_ShipStar)) THEN
      RETURN True;
    ELSE
      RETURN False;
    END IF;
  END Xplore_ShipSar_Voyage_in_Sync;

  -- kill stuck job's session
  PROCEDURE process_stuck_job_and_session(i_running_minutes NUMBER, i_message CLOB, l_action VARCHAR2) AS
    l_sid    V$SESSION.sid%TYPE := 0;
    l_serial V$SESSION.serial#%TYPE := 0;

  BEGIN
      SELECT sid, serial#
        INTO l_sid, l_serial
        FROM v$session
       WHERE schemaname = 'SBSAPEX'
         AND action = l_job_name;
    -- exception: if not found, the session has ended by now

    IF l_action = 'KILL_SESSION' AND l_sid > 0 AND l_serial > 0 THEN
      kill_apex_session(l_sid, l_serial);
      SHEX_MAIL_PKG.SEND_MAIL_H('default_from',
                              l_to_email,
                              i_running_minutes || 'm. Killed: ' || l_sid || ', ' || l_serial,
                              i_message);
    ELSIF l_action = 'TURNAROUND_SLOW' AND l_sid > 0 AND l_serial > 0 THEN
      SHEX_MAIL_PKG.SEND_MAIL_H('default_from',
                              l_to_email,
                              i_running_minutes || 'm. Turnaround Slow: ' || l_sid || ', ' || l_serial,
                              i_message);
    ELSE
      SHEX_MAIL_PKG.SEND_MAIL_H('default_from',
                              l_to_email,
                              i_running_minutes || 'm. Session running too long: ' || l_sid || ', ' || l_serial,
                              i_message);
    END IF;
  EXCEPTION
      WHEN OTHERS THEN
        -- didn't find the session which means it has finished by now
        l_sid    := 0;
        l_serial := 0;
/*    WHEN OTHERS THEN
      SHEX_MAIL_PKG.SEND_MAIL_H('default_from',
                              l_to_email,
                              i_running_minutes || 'm. Failed to kill: ' || l_sid || ', ' || l_serial,
                              'Monitor the time for hourly ShipStar refresh, kill stuck session on turnaround day');*/
  END process_stuck_job_and_session;


BEGIN
  --main block
  l_running_minutes := job_running_time();
  l_message := prepare_message();

  --l_running_minutes := 1.1;
  IF Xplore_ShipSar_Voyage_in_Sync() then
    IF l_running_minutes > 1.0 THEN
      -- regular refresh running too long, send email with session id to monitor 20180712 jl
      process_stuck_job_and_session(l_running_minutes, l_message, 'MONITOR_SESSION');
    ELSE
      NULL;
    END IF;
  ELSE
    -- Voyage turning - check and kill if job running for too long
    IF l_running_minutes > 14.0 THEN
      -- to avoid posting to wrong voyage 6/6/2018
      process_stuck_job_and_session(l_running_minutes, l_message, 'KILL_SESSION');
    ELSIF l_running_minutes > 1.0 THEN
      process_stuck_job_and_session(l_running_minutes, l_message, 'TURNAROUND_SLOW');
    ELSE
      NULL;
    END IF;
  END IF;

EXCEPTION
  WHEN OTHERS THEN
    shex_exception_handler_PKG.log_error('SHEX_KILL_STUCK_JOB',
                                         'shex_kill_stuck_jobs',
                                         SQLCODE,
                                         SQLERRM,
                                         'Error on shex_kill_stuck_jobs',
                                         'SENDEMAIL');
END shex_kill_stuck_job;

/
