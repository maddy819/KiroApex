--------------------------------------------------------
--  DDL for Function MD5HASH
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."MD5HASH" (str IN VARCHAR2)
  RETURN VARCHAR2 IS

  /*******************************************************************************
    Description : Function to compare any changes between any given columns
                    The sys.dbms_obfuscation_toolkit.md5 subprograms generate MD5 hashes of data.
                    The MD5 algorithm ensures data integrity by generating a 128-bit cryptographic message digest value from given data.

                    UTL_RAW.CAST_TO_RAW converts a value of data type VARCHAR2 into a raw value with the same number of bytes.
                    The input value is treated as if it were composed of single 8-bit bytes, not characters.  Multibyte character boundaries are ignored.
                    The data is not modified in any way, it is only changed to data type RAW.

                    RAWTOHEX converts raw to a character value containing its hexadecimal representation.

                  Called from shex_get_ss_data_pkg

    05/25/2014 Release 1 Initial release
    09/18/2014 Release 1.5.4 d 09182014 Added fnc description and exception handling
  *******************************************************************************/

 v_checksum VARCHAR2(32);

BEGIN
  v_checksum := LOWER( RAWTOHEX( UTL_RAW.CAST_TO_RAW( sys.dbms_obfuscation_toolkit.md5(input_string => str) ) ) );
  RETURN v_checksum;
EXCEPTION
 WHEN NO_DATA_FOUND THEN
  return NULL;
 WHEN OTHERS THEN --- rnp 09/18/2014
  shex_exception_handler_PKG.log_error('md5hash_FNC',
                                       'md5hash'||str,
                                       sqlcode,
                                       sqlerrm,
        'Error in md5hash fnc...','NOSENDEMAIL');
  return null;
END md5hash;

/
