--------------------------------------------------------
--  DDL for Procedure SHEX_LOG_AUDIT
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "SBSAPEX"."SHEX_LOG_AUDIT" (p_type      in VARCHAR2,
                                           p_tablename in VARCHAR2,
                                           p_tabledesc in VARCHAR2,
                                           p_colname   in VARCHAR2,
                                           p_old_value in VARCHAR2,
                                           p_new_value in VARCHAR2,
                                           p_record_pk in NUMBER,
                                           p_record_value in VARCHAR2 default null) IS

/*******************************************************************************
     Description : Audit log
       01/30/2014 Initial Release. Describe shex_audit_log table for column description
       04/06/2015 rnp Release 3.1.1 b Added new parameter
                                         p_record_value (Distinctive column value of the row being added/updated.
                                                         Only use by an insert/update/delete on shex_param (as of 04.02.2015))
  *******************************************************************************/

 p_coldesc varchar2(100);

 BEGIN
  select nvl(comments,p_colname) into p_coldesc
    from all_col_comments
   where table_name=p_tablename
     and column_name=p_colname;

  if p_old_value <> p_new_value or
     (p_old_value is null and p_new_value is not null) or
     (p_old_value is not null and p_new_value is null)
  then
   insert into shex_audit_log
    (type,
     table_name,
     table_desc,
     column_name,
     column_desc,
     old_value,
     new_value,
     record_pk,
     record_value,
     changed_by,
     changed_date)
   values
    (p_type,
     p_tablename,
     p_tabledesc,
     p_colname,
     p_coldesc,
     p_old_value,
     p_new_value,
     p_record_pk,
     p_record_value,
     NVL(v('APP_USER'), USER),
     sysdate);
  end if;

END SHEX_LOG_AUDIT;

/
