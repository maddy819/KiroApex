--------------------------------------------------------
--  DDL for Function PRINT_ZPL_STRING
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."PRINT_ZPL_STRING" (p_string IN VARCHAR2,p_printer IN VARCHAR2) RETURN VARCHAR2
AS
LANGUAGE JAVA
NAME 'ZebraPrint.print(java.lang.String,java.lang.String) return java.lang.String';

/
