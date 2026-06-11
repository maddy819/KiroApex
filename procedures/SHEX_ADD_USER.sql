--------------------------------------------------------
--  DDL for Procedure SHEX_ADD_USER
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "SBSAPEX"."SHEX_ADD_USER" IS

  nUserPk number;
  nRolePk number;

  BEGIN

    select axam_role_num  into nRolePk
      from axam_roles
     where description='ShoreX Super Admin';

    INSERT INTO axam_users
      (axam_user_num,
       first_name,
       last_name,
       e_mail_address,
       username,
       password,
       in_use,
       administrator,
       ship_code)
     values (
       axam_user_roles_seq.nextval,
       'Ewa',
       'Paluch',
       'epaluch@hollandamericagroup.com',
       'epa9430',
       dbms_obfuscation_toolkit.md5(input_string => 'Welcome123'),
       'Y',
       'N',
       'PCL')

      returning axam_user_num into nUserPk;

     insert into AXAM_USER_ROLES a
       (axam_user_role_num,
        axam_user_num,
        axam_role_num)
      values(
        axam_user_roles_seq.nextval,
        nUserPk,
        nRolePk) ;

     commit;

 END shex_add_user;

/
