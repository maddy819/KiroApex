--------------------------------------------------------
--  DDL for Package SHEX_SPECIAL_PROCEDURES
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_SPECIAL_PROCEDURES" AS

  PROCEDURE shex_param_update(p_param_name in varchar2
                             ,p_param_value in varchar2
                             ,p_switch in varchar2);

  PROCEDURE update_cabin_section;

END SHEX_SPECIAL_PROCEDURES;

/
