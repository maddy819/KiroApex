--------------------------------------------------------
--  DDL for Package LPRPRINT
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."LPRPRINT" 
as
   function CreateLabel(p_printerid number, p_filename varchar2, p_application varchar2) return
integer;
   host varchar2(100) := '172.29.212.40';
   rawnul raw(1) := utl_raw.cast_to_raw(chr(0));
   rawlf  raw(1) := utl_raw.cast_to_raw(chr(10));
   function send_ctrlfile(ipconn in out utl_tcp.connection, cfilehdr varchar2, ctrlfiledata
varchar2) return integer;
function ipconnect(p_printerid number) return utl_tcp.connection;
end;

/
