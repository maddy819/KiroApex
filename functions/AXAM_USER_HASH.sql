--------------------------------------------------------
--  DDL for Function AXAM_USER_HASH
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."AXAM_USER_HASH" (p_e_mail   in varchar2)
  return varchar2 is
  l_password varchar2(4000);
  --l_salt     varchar2(4000) := 'D4RYII6QOR4AKVG353O8766N37BL9Q';

  -- l_password varchar2(4000);
  --l_stored_password varchar2(4000);

  l_count number;

 begin
    select count(*)
      into l_count
      from axam_users u
     where upper(u.username) = upper(p_e_mail);

    if l_count > 0 then
     /* select password
        into l_stored_password
      from axam_i_users u
      where upper(u.username) =upper(p_e_mail);*/

      select dbms_random.string('X', 6) str
      into l_password
      from dual;
/*      l_password := utl_raw.cast_to_raw(dbms_obfuscation_toolkit.md5(input_string => l_stored_password ||
                                                                                     substr(l_salt,10,13) ||
                                                                                     p_e_mail ||substr(l_salt,4,10)));*/

    end if;



    return l_password;
  end;

/
