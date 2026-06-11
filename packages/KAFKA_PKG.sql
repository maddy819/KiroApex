--------------------------------------------------------
--  DDL for Package KAFKA_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."KAFKA_PKG" as

    G_auto_offset_reset varchar2(50) := 'earliest';
    G_auto_commit_enable varchar2(10) :='false';
    tendpoint varchar2(500);
    TREMOTESERVERID  constant  varchar2(100) := 'Kafka_Rest_Proxy_Endpoint';
    
    function createinstance (pgroup varchar2, pname varchar2, ptopic varchar2)  return varchar2;
    function deleteinstance (pgroup varchar2, pname varchar2)  return varchar2;
    function addmsg(ptopic varchar2, pkey varchar2, pmsg varchar2, pvalue varchar2)  return varchar2;
    function addnmsg(ptopic varchar2, pmsg varchar2)  return varchar2;
    function changeoffset (pgroup varchar2, pname varchar2, ptopic varchar2, poffset NUMBER)  return varchar2;
    function getClusterId return varchar2;
    function commitOffset (pgroup varchar2, pname varchar2) return varchar2;
    function getOffsets (pgroup varchar2,pname varchar2) return varchar2;

end "KAFKA_PKG";

/
