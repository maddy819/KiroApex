--------------------------------------------------------
--  DDL for Package SHEX_MAIL_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_MAIL_PKG" IS
  ------------------------------------------------------------------------------
  PROCEDURE SEND_MAIL(p_sender     IN VARCHAR2,
                      p_recipients IN VARCHAR2,
                      p_subject    IN VARCHAR2,
                      p_message    IN VARCHAR2);

  PROCEDURE SEND_MAIL_H(p_sender     IN VARCHAR2,
                      p_recipients IN VARCHAR2,
                      p_subject    IN VARCHAR2,
                      p_message    IN VARCHAR2);
  ------------------------------------------------------------------------------
  PROCEDURE Send_Mail_New_Voy_Batch_Post(show_voyage shex_voyage.voyage_no%TYPE);

  ------------------------------------------------------------------------------
  PROCEDURE SEND_PRERES_EMAIL;

  ------------------------------------------------------------------------------
  PROCEDURE SEND_VENDOR_EMAIL(p_to_email     IN VARCHAR2,
                              p_comments     IN VARCHAR2,
                              p_list_tour_sc IN VARCHAR2,
                              p_voyage_no    IN VARCHAR2,
                              p_port_date    IN VARCHAR2,
                              p_port_code    IN VARCHAR2, --- rnp 06/08/2017
                              p_sel_vendor   IN VARCHAR2,
                              p_only_pax     IN VARCHAR2);
  ------------------------------------------------------------------------------
  PROCEDURE SEND_SMTP(p_from       IN VARCHAR2,
                      p_to         IN VARCHAR2,
                      p_attachment IN CLOB,
                      p_subject    IN VARCHAR2,
                      p_message    IN CLOB,
                      p_filename   IN VARCHAR2);

  ------------------------------------------------------------------------------
  FUNCTION GET_MEDICAL_DESCRIPTIONS(p_code_list IN VARCHAR2) RETURN VARCHAR2;

  ------------------------------------------------------------------------------
  PROCEDURE SEND_DW_REPORTS(p_voyage IN VARCHAR2, p_to_email IN VARCHAR2);

------------------------------------------------------------------------------
END SHEX_MAIL_PKG;

/
