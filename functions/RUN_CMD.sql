--------------------------------------------------------
--  DDL for Function RUN_CMD
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."RUN_CMD" ( p_cmd  in varchar2) return number
    as
    language java
    name 'PrintUtil.RunThis(java.lang.String) return integer';

/
