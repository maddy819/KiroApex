--------------------------------------------------------
--  DDL for Function SHEX_AUTHORIZE_SUPERADMIN
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."SHEX_AUTHORIZE_SUPERADMIN" (app_id_in   IN PLS_INTEGER,
                                                              username_in IN VARCHAR2)
  RETURN BOOLEAN IS

  CURSOR app_cur(app_id_p PLS_INTEGER, user_p VARCHAR2) IS
    SELECT DISTINCT ma.axam_application_num
      FROM axam_users        mu,
           axam_user_roles   mur,
           axam_roles        mr,
           axam_app_roles    mar,
           axam_applications ma
     WHERE mu.axam_user_num = mur.axam_user_num
       AND mur.axam_role_num = mr.axam_role_num
       AND mr.axam_role_num = mar.axam_role_num
       AND mar.axam_application_num = ma.axam_application_num
       AND UPPER(mu.username) = user_p
       AND ma.application_id = app_id_p
       AND ma.in_use = 'Y'
       AND mr.in_use = 'Y'
       AND mu.in_use = 'Y'
       AND upper(mr.description) = 'SHOREX SUPER ADMIN';

  result_v BOOLEAN := FALSE;

BEGIN
  FOR app_rec IN app_cur(app_id_in, username_in) LOOP
    result_v := TRUE;
  END LOOP;
  RETURN result_v;
END SHEX_AUTHORIZE_SUPERADMIN;

/
