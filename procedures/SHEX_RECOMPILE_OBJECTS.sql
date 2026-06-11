--------------------------------------------------------
--  DDL for Procedure SHEX_RECOMPILE_OBJECTS
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "SBSAPEX"."SHEX_RECOMPILE_OBJECTS" is

/*******************************************************************************
    Description : Recompile invalid objects
       04/06/2015 rnp added object type = VIEW
       04/272016 rnp excluded the SHEX_PROCESS_QUEUE_PKG
  *******************************************************************************/


BEGIN

  FOR cur_rec IN (SELECT object_name, object_type
                    FROM user_objects
                   WHERE object_type in ('VIEW', 'TRIGGER', 'PROCEDURE', 'FUNCTION')
                     AND status != 'VALID') LOOP
    BEGIN

      EXECUTE IMMEDIATE 'ALTER ' || cur_rec.object_type || ' ' ||
                        cur_rec.object_name || ' COMPILE';

    EXCEPTION
      WHEN OTHERS THEN
        DBMS_OUTPUT.put_line(cur_rec.object_type || ' : ' ||
                             cur_rec.object_name);
    END;
  END LOOP;

  FOR cur_rec IN (SELECT object_name,
                         object_type,
                         DECODE(object_type,
                                'PACKAGE',
                                1,
                                'PACKAGE BODY',
                                2,
                                2) AS recompile_order
                    FROM user_objects
                   WHERE object_type IN ('PACKAGE', 'PACKAGE BODY')
                     AND status != 'VALID'
                     --- rnp 04/27/2016 cannot be recompiled if shex_process_queue job is running
                     AND object_name not in ('SHEX_PROCESS_QUEUE_PKG','SHEX_SALES_PKG','SHEX_WS_PKG')
                   ORDER BY 3) LOOP
    BEGIN

        EXECUTE IMMEDIATE 'ALTER PACKAGE '  ||
                          cur_rec.object_name || ' COMPILE';

        EXECUTE IMMEDIATE 'ALTER PACKAGE '  ||
                          cur_rec.object_name || ' COMPILE BODY';

    EXCEPTION
      WHEN OTHERS THEN
        DBMS_OUTPUT.put_line(cur_rec.object_type || ' : ' ||
                             cur_rec.object_name);
    END;
  END LOOP;

END SHEX_RECOMPILE_OBJECTS;

/
