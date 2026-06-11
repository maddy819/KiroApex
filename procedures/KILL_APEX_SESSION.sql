--------------------------------------------------------
--  DDL for Procedure KILL_APEX_SESSION
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "SBSAPEX"."KILL_APEX_SESSION" (pn_sid    number,
                                              pn_serial number) as
  lv_user varchar2(30);
begin
  select username
    into lv_user
    from v$session
   where sid = pn_sid
     and serial# = pn_serial;
  if lv_user like ('%APEX%') or lv_user like ('%FINAX%') or lv_user like ('%DRYDOCK%') then
    execute immediate 'alter system kill session ''' || pn_sid || ',' ||
                      pn_serial || '''';
  else
    raise_application_error(-20000,
                            'Attempt to kill protected system session has been blocked.');
  end if;
end;

/
