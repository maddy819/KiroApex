--------------------------------------------------------
--  DDL for Package OBR_UTILS_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."OBR_UTILS_PKG" IS

/*
******************************************************************************
  Author  : Sreehari Kota
  Created : 2018-04-25
  Purpose : Post P5 charges from Ship App for OBR Initiatives Program
  Modified: 2018-07-28
  Version:  1.0
  All trapped errors found in logger.logger_logs
  © 2017 Holland America Group

******************************************************************************
*/

  -- Public type declarations
  SUBTYPE t_bool_int IS PLS_INTEGER;

  -- table column name
  SUBTYPE t_column IS user_tab_columns.column_name%TYPE;

  -- ISIS corporate registration number
  SUBTYPE t_compound_id IS VARCHAR2(50);

  -- constraint name
  SUBTYPE t_constraint IS user_cons_columns.constraint_name%TYPE;

  -- corporate copyright
  SUBTYPE t_copyright IS VARCHAR2(100);

  SUBTYPE t_database IS v$database.name%TYPE;

  -- table datatype
  SUBTYPE t_datatype IS user_tab_columns.data_type%TYPE;

  -- database link
  SUBTYPE t_dblink IS user_db_links.db_link%TYPE;

  -- domain
  SUBTYPE t_domain IS VARCHAR2(64);

  -- email e.g. jgracia@princesscruises.com
  SUBTYPE t_email IS VARCHAR2(100);

  -- email body
  SUBTYPE t_email_body IS VARCHAR2(32767);

  -- multiple email recipients
  SUBTYPE t_email_multiples IS VARCHAR2(1000);

  -- email subject line
  SUBTYPE t_email_subj IS VARCHAR2(500);

  -- standard error message
  SUBTYPE t_errmsg IS VARCHAR2(4000);

  -- hostname
  SUBTYPE t_hostname IS VARCHAR2(64);

  -- standard table id column
  SUBTYPE t_id IS NUMBER(9);

  -- database instance name
  SUBTYPE t_instance IS VARCHAR2(16);

  -- database job name
  SUBTYPE t_job_name IS user_scheduler_jobs.job_name%TYPE;

  -- database hostname
  SUBTYPE t_host_name IS VARCHAR2(64);

  -- ldap attribute name
  SUBTYPE t_ldap_attr_name IS VARCHAR2(256);

  -- ldap attribute value
  SUBTYPE t_ldap_attr_value IS VARCHAR2(200);

  -- session module name
  SUBTYPE t_module IS v$session.module%TYPE;

  -- standard message
  SUBTYPE t_msg IS VARCHAR2(4000);

  -- materialized view name
  SUBTYPE t_mview_name IS user_mviews.mview_name%TYPE;

  -- database object name
  SUBTYPE t_object_name IS user_objects.object_name%TYPE;

  -- database object type
  SUBTYPE t_object_type IS user_objects.object_type%TYPE;

  -- database schema or owner
  SUBTYPE t_owner IS VARCHAR2(30);

  -- standard procedure/function name
  SUBTYPE t_proc IS VARCHAR2(100);

  -- rollback segment name
  SUBTYPE t_rbs_name IS VARCHAR2(30);

  -- database role
  SUBTYPE t_role IS user_role_privs.granted_role%TYPE;

  -- database schema or owner
  SUBTYPE t_schema IS VARCHAR2(30);

  -- database sequence name
  SUBTYPE t_sequence IS user_sequences.sequence_name%TYPE;

  -- Princess/HAGroup ship code ids
  SUBTYPE t_ship_code IS VARCHAR2(3);

  -- standard sql statement
  SUBTYPE t_sql IS VARCHAR2(4000);

  -- table name
  SUBTYPE t_table IS user_tables.table_name%TYPE;

  -- URL
  SUBTYPE t_url IS VARCHAR2(1000);

  -- tablespace name
  SUBTYPE t_tablespace IS user_tables.tablespace_name%TYPE;

  -- large varchar2 definition - 4000 bytes
  SUBTYPE t_varchar2 IS VARCHAR2(4000);

  -- large plsql varchar2 definition - 32767 bytes
  SUBTYPE t_varchar2_lg IS VARCHAR2(32767);

  -- Public constant declarations
  --
  c_true   CONSTANT t_bool_int := 1;
  c_false  CONSTANT t_bool_int := 0;
  c_table  CONSTANT t_bool_int := 1;
  c_file   CONSTANT PLS_INTEGER := 2;
  c_screen CONSTANT PLS_INTEGER := 3;
  -- end of gdef.

  SUBTYPE t_directory IS all_directories.DIRECTORY_NAME%TYPE;
  SUBTYPE t_gift_type IS VARCHAR2(20);
  SUBTYPE t_instance_type IS VARCHAR2(5);
  SUBTYPE t_param_value IS VARCHAR2(100);
  SUBTYPE t_voyage IS VARCHAR2(5);
  SUBTYPE t_user IS VARCHAR2(20);
  -- SUBTYPE t_ship_code IS obr_vessels.ship_code%TYPE;
  SUBTYPE t_password IS VARCHAR2(50);
  SUBTYPE t_count is NUMBER;
  -- SUBTYPE t_email_body IS VARCHAR2(4000);
  -- SUBTYPE t_email_subject IS VARCHAR2(4000);
  -- SUBTYPE t_email_recips IS obr_users.email_id%TYPE;SUBTYPE t_filename IS VARCHAR2(255);


  TYPE t_obr_gift_types_tab IS TABLE OF t_gift_type INDEX BY PLS_INTEGER;

  --Public constant declarations
  c_file_dir CONSTANT t_directory := 'SHOREX_FILES';
  c_true     CONSTANT t_bool_int := 1; --true
  c_false    CONSTANT t_bool_int := 0; --false

  -- Public function and procedure declarations
  -----------------------------------------------------------------------------
  PROCEDURE PFiveCharge(p_voyage IN obr_full_listing_final.voyage%TYPE,
                        p_method      IN VARCHAR2 := 'GET');
  -----------------------------------------------------------------------------
  function F_MY_LIST(p_ship_code IN VARCHAR2, p_id IN VARCHAR2)
  return VARCHAR2;
  -----------------------------------------------------------------------------
  function F_PAX_NAME(p_voyage in shex_pax_list.voyage%type, p_cabin in shex_pax_list.cabin%type)
  return VARCHAR2;
  -----------------------------------------------------------------------------
  FUNCTION getobtype(p_gift_type in varchar2, p_id IN VARCHAR2)
  RETURN varchar2;
  -----------------------------------------------------------------------------
  PROCEDURE p_getgiftslist_data;
  -----------------------------------------------------------------------------
  PROCEDURE p_GetAltDiningVenues_Data;
  -----------------------------------------------------------------------------
  PROCEDURE p_GetobTypeCodes_Data;
  -----------------------------------------------------------------------------
  PROCEDURE GetDataFromCorp;
  -----------------------------------------------------------------------------
END obr_utils_pkg;

/
