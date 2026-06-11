--------------------------------------------------------
--  DDL for Package SHEX_TICKETS_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_TICKETS_PKG" AS

  PROCEDURE create_collection (p_voyage in shex_tickets.voyage%type,
                               p_port in varchar2);

  PROCEDURE update_collection (p_voyage in shex_tickets.voyage%type,
                               p_voyage_day_date in varchar2,
                               p_language_code in shex_tickets.language_code%type);

  FUNCTION save_to_table (p_voyage in shex_tickets.voyage%type)
  return varchar2;

  FUNCTION validate_time (p_time in varchar2)
  return varchar2;

  FUNCTION validate_max (p_max in varchar2)
  return varchar2;

END SHEX_TICKETS_PKG;

/
