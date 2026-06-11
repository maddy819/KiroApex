--------------------------------------------------------
--  DDL for Function AXAM_AUTHENTICATE_GXD_USER
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."AXAM_AUTHENTICATE_GXD_USER" (p_username IN VARCHAR2,
                                                      p_password IN VARCHAR2)
  RETURN BOOLEAN IS
  CURSOR m_cur(username_p VARCHAR, password_p VARCHAR) IS
    SELECT COUNT(*) user_count
      FROM AXAM_users
     WHERE UPPER(username) = username_p
       AND PASSWORD = password_p
       AND in_use = 'Y'
       AND upper(p_username) in (
                                  SELECT upper(mu.username)
                                FROM axam_users        mu,
                                     axam_user_roles   mur,
                                     axam_roles        mr,
                                     axam_app_roles    mar,
                                     axam_applications ma
                               WHERE mu.axam_user_num = mur.axam_user_num
                                 AND mur.axam_role_num = mr.axam_role_num
                                 AND mr.axam_role_num = mar.axam_role_num
                                 AND mar.axam_application_num = ma.axam_application_num
                                 AND UPPER(mu.username) = upper(p_username)
                                 AND ma.application_id = 104
                                 AND ma.in_use = 'Y'
                                 AND mr.in_use = 'Y'
                                 AND mu.in_use = 'Y')

       ;
  result_v BOOLEAN := FALSE;
BEGIN
  FOR m_rec IN m_cur(p_username,
                     dbms_obfuscation_toolkit.md5(input_string => p_password)) LOOP
    IF m_rec.user_count = 1 THEN
      result_v := TRUE;
    END IF;
  END LOOP;
  RETURN result_v;
END AXAM_AUTHENTICATE_GXD_USER;


/
