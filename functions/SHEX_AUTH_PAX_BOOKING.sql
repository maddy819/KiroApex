--------------------------------------------------------
--  DDL for Function SHEX_AUTH_PAX_BOOKING
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."SHEX_AUTH_PAX_BOOKING" (p_username  IN VARCHAR2,
                                          p_password  IN VARCHAR2)
  RETURN BOOLEAN IS
  CURSOR m_cur(firstname_p VARCHAR2, lastname_p VARCHAR2,-- birth_date_p date,
  cabin_no_p varchar2, cc_no_p varchar2) IS
    SELECT COUNT(*) user_count
      FROM shex_pax_list p, shex_cabin_folio c
     WHERE p.cabin = c.cabin
      and upper(p.first_name) = upper(firstname_p)
      and upper(p.last_name)  = upper(lastname_p)
     -- and to_char(p.birth_date,'DD-MON-YYYY')        =  to_char(birth_date_p, 'DD-MON-YYYY')
      and upper(p.cabin) = upper(cabin_no_p)
      and c.folio_no = cc_no_p;
 result_v BOOLEAN := FALSE;
 l_cabin_no    shex_pax_list.cabin%type;
 l_cc_no       shex_cabin_folio.folio_no%type;
BEGIN
  l_cabin_no := V('P101_CABIN_NO');
  l_cc_no    := V('P101_CRUISE_CARD_NO');
  shex_exception_handler_PKG.log_error ('SHEX_AUTH_PAX_BOOKING',
            'SHEX_AUTH_PAX_BOOKING',
            0,
            null,
            'l_cabin_no='||l_cabin_no||',l_cc_no='||l_cc_no||
            ',p_firstname='||p_username||',p_lastname='||p_password ,
            'NOSENDEMAIL');

  FOR m_rec IN m_cur(p_username,
                     p_password,
                    -- P_Birth_date,
                     l_cabin_no,
                     l_cc_no ) LOOP
    IF m_rec.user_count = 1 THEN
      result_v := TRUE;
    END IF;
  END LOOP;
  RETURN result_v;
END SHEX_AUTH_PAX_BOOKING;

/
