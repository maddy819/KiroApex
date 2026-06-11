--------------------------------------------------------
--  DDL for Package SHEX_EXCEPTION_HANDLER_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_EXCEPTION_HANDLER_PKG" is
  --log an error, pragma autonomous transaction
  procedure log_error (P_PACKAGE_NAME in VARCHAR2,
                       p_PROC_FUNC_NAME in VARCHAR2,
                       p_SQLCODE in VARCHAR2,
                       p_SQLERRM in VARCHAR2,
                       p_ERROR_MESSAGE in varchar2,
                       p_immediate_email in varchar2); --SENDEMAIL or NOSENDEMAIL

  procedure email_error;           --every hour email list of errors? daily?
  procedure ws_error (p_minutes_back in number);
  procedure system_check;
end shex_exception_handler_PKG;

/
