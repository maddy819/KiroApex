--------------------------------------------------------
--  DDL for Function AXAM_AUTHENTICATE_M_USER
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."AXAM_AUTHENTICATE_M_USER" (p_username IN VARCHAR2,
                                                    p_password IN VARCHAR2)
  RETURN BOOLEAN IS
  CURSOR m_cur(username_p VARCHAR, password_p VARCHAR) IS
    SELECT COUNT(*) user_count
      FROM AXAM_users
     WHERE UPPER(username) = username_p
       AND PASSWORD = password_p
       AND in_use = 'Y';
  result_v BOOLEAN := FALSE;
BEGIN
  FOR m_rec IN m_cur(p_username,
                     dbms_obfuscation_toolkit.md5(input_string => p_password)) LOOP
    IF m_rec.user_count = 1 THEN
      result_v := TRUE;
    END IF;
  END LOOP;
  RETURN result_v;
END AXAM_AUTHENTICATE_M_USER;

/
