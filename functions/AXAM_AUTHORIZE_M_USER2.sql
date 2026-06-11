--------------------------------------------------------
--  DDL for Function AXAM_AUTHORIZE_M_USER2
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."AXAM_AUTHORIZE_M_USER2" (app_num_in  IN PLS_INTEGER,
                                                  username_in IN VARCHAR2)
  RETURN varchar IS
  CURSOR app_cur(app_num_p PLS_INTEGER, user_p VARCHAR2) IS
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
       AND ma.AXAM_application_num = app_num_p
       AND ma.in_use = 'Y'
       AND mr.in_use = 'Y'
       AND mu.in_use = 'Y';
  result_v varchar2(1) := 'N';
BEGIN
  FOR app_rec IN app_cur(app_num_in, username_in) LOOP
    result_v := 'Y';
  END LOOP;
  RETURN result_v;
END AXAM_authorize_m_user2;

/
