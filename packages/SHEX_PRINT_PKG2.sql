--------------------------------------------------------
--  DDL for Package SHEX_PRINT_PKG2
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_PRINT_PKG2" is

v_run_start_dt      DATE;
v_row_processed_qt  NUMBER;

type t_sales_pk is table of number index by pls_integer;

type t_sales_dtl_pk is table of number index by pls_integer;
--type l_a_sales_dtl_pk is table of number index by pls_integer;

  PROCEDURE init_collections;
  PROCEDURE clear_collections;

  PROCEDURE print_tour_tix_batch (P_VOYAGE IN VARCHAR2,
                               P_CATEGORY IN VARCHAR2,
                               P_TIX_TYPE IN VARCHAR2,
                               P_TIX_SORT IN VARCHAR2,
                               P_PRINTER IN VARCHAR2,
                               P_PRINT_TYPE IN VARCHAR2,
                               P_CABIN_FROM IN VARCHAR2,
                               P_CABIN_TO IN VARCHAR2,
                               P_DATE_FROM IN DATE DEFAULT NULL,
                               P_DATE_TO IN DATE DEFAULT NULL,
                               P_ALERT OUT VARCHAR2,
                               P_ALERT_MSG OUT CLOB);

  PROCEDURE main_batch (P_VOYAGE IN VARCHAR2,
                               P_CATEGORY IN VARCHAR2,
                               P_TIX_TYPE IN VARCHAR2,
                               P_TIX_SORT IN VARCHAR2,
                               P_PRINT1 IN VARCHAR2 DEFAULT NULL,
                               P_PRINT2 IN VARCHAR2 DEFAULT NULL,
                               P_PRINT3 IN VARCHAR2 DEFAULT NULL,
                               P_PRINT4 IN VARCHAR2 DEFAULT NULL,
                               P_CABIN_FROM IN VARCHAR2,
                               P_CABIN_TO IN VARCHAR2,
                               P_DATE_FROM IN DATE DEFAULT NULL,
                               P_DATE_TO IN DATE DEFAULT NULL);

  PROCEDURE update_print_count(P_VOYAGE IN VARCHAR2,
                               P_CATEGORY IN VARCHAR2,
                               P_TIX_TYPE IN VARCHAR2,
                               P_TIX_SORT IN VARCHAR2,
                               P_PRINT1 IN VARCHAR2,
                               P_PRINT2 IN VARCHAR2,
                               P_PRINT3 IN VARCHAR2,
                               P_PRINT4 IN VARCHAR2,
                               P_CABIN_FROM IN VARCHAR2,
                               P_CABIN_TO IN VARCHAR2,
                               P_DATE_FROM IN DATE DEFAULT NULL,
                               P_DATE_TO IN DATE DEFAULT NULL,
                               P_EXCEPTION IN VARCHAR2 DEFAULT 'N');

  PROCEDURE shex_ws_log   (i_created_by IN VARCHAR2,
                           i_ws_name    IN VARCHAR2,
                           i_data_in    IN CLOB,
                           i_data_out   IN CLOB,
                           i_url        IN VARCHAR2,
                           i_resp_code  IN NUMBER,
                           i_resp_msg   IN VARCHAR2);

  PROCEDURE print_test_ticket;

  -- Print Ticket from Print Duplicate Button in "Booking" Page
  PROCEDURE print_ticket_sales(P_SALES_PK IN T_SALES_PK,
                               P_LANGUAGE IN VARCHAR2,
                               P_PRINTER IN VARCHAR2 DEFAULT NULL,
                               P_TICKET IN VARCHAR2 DEFAULT 'T'); -- Ticket Only

  -- Print Transfer Receipt Ticket from Transfer Button in "Booking" Page
  PROCEDURE print_ticket_transfer(P_SALES_DTL_PK IN T_SALES_DTL_PK,
                                  P_LANGUAGE IN VARCHAR2,
                                  P_PRINTER IN VARCHAR2 DEFAULT NULL,
                                  P_TICKET IN VARCHAR2 DEFAULT 'R'); -- Receipt Only

  -- Print new Booked Ticket/Receipt from Process Button in "Booking" Page
  PROCEDURE print_tickets (p_trans_number in shex_tour_sales_hdr.trans_number%type,
                           p_language in varchar2, p_printer in varchar2 default null,
                           p_ticket in varchar2 default 'A'); -- Ticket and Receipt

  -- Print Cancelled Receipt from Process Button in "Booking" Page
   PROCEDURE print_ticket_cancel (P_SALES_DTL_PK IN T_SALES_DTL_PK,
                                  P_LANGUAGE IN VARCHAR2,
                                  P_PRINTER IN VARCHAR2 DEFAULT NULL,
                                  P_REFUND_TYPE IN VARCHAR2 DEFAULT 'C',
                                  P_TICKET IN VARCHAR2 DEFAULT 'R'); -- Receipt Or None


END SHEX_PRINT_PKG2;

/
