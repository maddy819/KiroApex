--------------------------------------------------------
--  DDL for Function CONVERT_CHAR
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."CONVERT_CHAR" 
(
  P_STRING_VALUE IN VARCHAR2, P_SOURCE IN VARCHAR2 DEFAULT 'P'
) RETURN VARCHAR2 AS
  l_string_value shex_tickets.desc_1%type;
BEGIN
  -- Remove double quote for PRINTING purposes only
  IF NVL(INSTR(p_string_value,'"'),0) > 0 AND P_SOURCE = 'P' THEN
     l_string_value := replace(p_string_value,'"', '\"');
  -- Remove single quote for PRINTING purposes only
  ELSIF NVL(INSTR(p_string_value,''''),0) > 0 AND P_SOURCE = 'P' THEN
     l_string_value := replace(p_string_value,'''', CHR(39));
  -- Remove tabs
  ELSIF NVL(INSTR(p_string_value,CHR(9)),0) > 0 THEN
     l_string_value := replace(p_string_value,CHR(9),  '');
  -- Remove newline
  ELSIF NVL(INSTR(p_string_value,CHR(10)),0) > 0 THEN
     l_string_value := replace(p_string_value,CHR(10), '');
  -- Remove carriage return
  ELSIF NVL(INSTR(p_string_value,CHR(13)),0) > 0 THEN
     l_string_value := replace(p_string_value,CHR(13), '');
  ELSE
     l_string_value := p_string_value;
  END IF;

  RETURN l_string_value;
END CONVERT_CHAR;

/
