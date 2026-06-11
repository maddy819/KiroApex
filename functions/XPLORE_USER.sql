--------------------------------------------------------
--  DDL for Function XPLORE_USER
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."XPLORE_USER" (p_username IN VARCHAR2)
  RETURN VARCHAR2 IS
   ncnt number;
BEGIN
  select count(*) into nCnt
    from axam_users
   where upper(username) = upper(p_username);

  if p_username='SBSAPEX' then
    return 'Y';
  elsif nvl(nCnt,0) > 0 then
     return 'Y';
  else
    return 'N';
  end if;
END xplore_user;

/
