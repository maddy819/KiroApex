--------------------------------------------------------
--  DDL for Function AXAM_AUTHORIZE_M_USER
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."AXAM_AUTHORIZE_M_USER" (app_id_in   IN PLS_INTEGER,
                                                 username_in IN VARCHAR2)
  RETURN BOOLEAN IS
  CURSOR app_cur(app_id_p PLS_INTEGER, user_p VARCHAR2) IS
    SELECT DISTINCT ma.AXAM_application_num
      FROM AXAM_users        mu,
           AXAM_user_roles   mur,
           AXAM_roles        mr,
           AXAM_app_roles    mar,
           AXAM_applications ma
     WHERE mu.AXAM_user_num = mur.AXAM_user_num
       AND mur.AXAM_role_num = mr.AXAM_role_num
       AND mr.AXAM_role_num = mar.AXAM_role_num
       AND mar.AXAM_application_num = ma.AXAM_application_num
       AND UPPER(mu.username) = user_p
       AND ma.application_id = app_id_p
       AND ma.in_use = 'Y'
       AND mr.in_use = 'Y'
       AND mu.in_use = 'Y';
  result_v BOOLEAN := FALSE;
BEGIN
  FOR app_rec IN app_cur(app_id_in, username_in) LOOP
    result_v := TRUE;
  END LOOP;
  RETURN result_v;
END AXAM_authorize_m_user;

/
