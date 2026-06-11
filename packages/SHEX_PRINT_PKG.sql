--------------------------------------------------------
--  DDL for Package SHEX_PRINT_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_PRINT_PKG" is

  /*******************************************************************************
    Author : Sidney Tee
    Date : 01/20/2014
    Description : Package to manage print functions.
    Release 1.3.1 08/13/2014 STee: Remove rollbacks
            1.4.5 08/26/2014 STee: Update print_ticket_cancel - print receipts
            1.5.2 09/10/2014 STee: Update print_tour_tix batch - check print_enabled_flag
                                   Update print_ticket_sales - add back commit
                        PBelanger: Update print_ticket_cancel
            1.5.4 09/19/2014 STee: Update all procedure exceptions to call
                                   shex_exception_handler_pkg.log_error
            1.7.x 10/16/2014 STee: Update print_tickets to add condition for checking
                                   if ticket verbiage exists (for future voyage bookings).
            1.9.x 11/14/2014 STee: Add update_print_flag
                                   Update process to be able to print either Odd or
                                   Even cabins only (update_print_count, main_batch)
            2.0.13 12/10/2014 STee:Add run_test_ticket
                                   Update test ticket to use Print Flags (1-to-4)
                                   Add Exception Count to update_print_count
            2.0.22 12/23/2014 STee:Update print_ticket_cancel
                                   Add check on ticket_type to verify if user wants to
                                   print receipt on cancellation instead of print by default
            2.0.26 01/08/2015 STee:Update print_ticket_sales
                                   Allow user to print duplicate ticket or receipt
                                   depending on p_ticket value (no longer passing T only)
                                  :Update print_tour_tix_batch to print by Section
                                  :Update print procedures Ticket Details to include
                                   Ship Name, Section and remove Berth#
            2.0.27 01/13/2015 STee:Update print_test_ticket to include Ship Name, Section
                                   and remove Berth#
            2.0.29 01/22/2015 STee:Update ticket print fonts
            2.0.30 01/27/2015 STee:Update Section to varchar2(3). Add verbiage on receipts
            2.1.13 02/19/2015 STee:Update ticket receipt to include tour subcode
                                  :Add Booking Flag (All, Waitlist, Mobile)
            2.3.01 03/05/2015 STee:Foreign language changes
            2.4.01 03/17/2015 STee:Foreign language changes - Add get_language_cd
            2.4.10 03/23/2015 STee:Foreign language changes - update pax embark port (4-chars)
            3.3.1b 04/28/2015 STee:Update print_tickets (Booking Page)
                                   Update print_count = 0 and print_flag = Y if user chooses "None"
                                   since these tickets are for bookings that users will not want to print
                                   Add "O=Not Booked" Category
                                   Add p_tix_type = 'B' (new) means print tickets not previously printed
                                   for ACTIVE pax only
            3.4.1  06/22/2015 STee:New for IP (CO update soon) MOD(ASCII(substr(h.pax_cabin,length(h.pax_cabin),1)),2)
                                   Add trim of ticket descriptions to avoid trailing spaces which caused
                                   batch print errors on Coral Princess.
                                   Update print_tickets, print_ticket_sales to resolve DUPLICATE not showing
                                   up on the ticket due to using print_flag instead of print_count
                                   Increased size of v_tour_all on print_ticket_transfer
			4.0.0  01/06/2020 Santi:New printing functionality added with the stored procedures
									SEND_TO_QUEUE and BLOB2FILE to send tickets directly to the
									printer queue. Works in conjunction with the new parameters defined
									in SHEX_PARAM table
*******************************************************************************/

v_run_start_dt      DATE;
v_row_processed_qt  NUMBER;

type t_sales_pk is table of number index by pls_integer;

type t_sales_dtl_pk is table of number index by pls_integer;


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
                               P_BOOKING_FLAG IN VARCHAR2,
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
                               P_PRINTCAB1 IN VARCHAR2 DEFAULT NULL,
                               P_PRINTCAB2 IN VARCHAR2 DEFAULT NULL,
                               P_PRINTCAB3 IN VARCHAR2 DEFAULT NULL,
                               P_PRINTCAB4 IN VARCHAR2 DEFAULT NULL,
                               P_CABIN_FROM IN VARCHAR2,
                               P_CABIN_TO IN VARCHAR2,
                               P_DATE_FROM IN DATE DEFAULT NULL,
                               P_DATE_TO IN DATE DEFAULT NULL,
                               P_BOOKING_FLAG IN VARCHAR2 DEFAULT 'N');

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
                               P_EXCEPTION IN VARCHAR2 DEFAULT 'N',
                               P_BOOKING_FLAG IN VARCHAR2 DEFAULT 'N');

  PROCEDURE shex_ws_log   (i_created_by IN VARCHAR2,
                           i_ws_name    IN VARCHAR2,
                           i_data_in    IN CLOB,
                           i_data_out   IN CLOB,
                           i_url        IN VARCHAR2,
                           i_resp_code  IN NUMBER,
                           i_resp_msg   IN VARCHAR2);

  PROCEDURE print_test_ticket(P_PRINT1 IN VARCHAR2 DEFAULT NULL,
                              P_PRINT2 IN VARCHAR2 DEFAULT NULL,
                              P_PRINT3 IN VARCHAR2 DEFAULT NULL,
                              P_PRINT4 IN VARCHAR2 DEFAULT NULL);

  PROCEDURE run_test_ticket(P_PRINTERNAME IN VARCHAR2,
                            P_ALERT OUT VARCHAR2,
                            P_ALERT_MSG OUT CLOB);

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


  PROCEDURE print_tickets_mobile (p_trans_number in shex_tour_sales_hdr.trans_number%type,
                           p_language in varchar2, p_printer in varchar2 default null,
                           p_ticket in varchar2 default 'T',
                           p_voyage in varchar2);

  -- Print Cancelled Receipt from Process Button in "Booking" Page
  PROCEDURE print_ticket_cancel (p_sales_pk in t_numbers,
                                  p_language in varchar2,
                                  p_printer in varchar2 default null,
                                  p_refund_type in varchar2 default 'C'); -- Receipt Only

  -- Update Print Flag and Counts when Cabin Odd/Even Flag is updated
  PROCEDURE update_print_flag(P_VOYAGE IN VARCHAR2,
                               P_CATEGORY IN VARCHAR2,
                               P_TIX_TYPE IN VARCHAR2,
                               P_TIX_SORT IN VARCHAR2,
                               P_PRINT1 IN VARCHAR2,
                               P_PRINT2 IN VARCHAR2,
                               P_PRINT3 IN VARCHAR2,
                               P_PRINT4 IN VARCHAR2,
                               P_PRINTCAB1 IN VARCHAR2,
                               P_PRINTCAB2 IN VARCHAR2,
                               P_PRINTCAB3 IN VARCHAR2,
                               P_PRINTCAB4 IN VARCHAR2,
                               P_EXCEPTION IN VARCHAR2 DEFAULT 'N',
                               P_BOOKING_FLAG IN VARCHAR2 DEFAULT 'N');

  -- Get passenger cabin section#
  FUNCTION get_pax_section (p_cabin in shex_cabin.cabin%type) return number;

  FUNCTION get_verbiage_id (p_language in shex_pax_list.language_code%type DEFAULT 'ENG',
                            p_voyage   in shex_tickets.voyage%type,
                            p_subcode  in shex_tickets.tour_subcode%type) return number;

  FUNCTION get_language_cd (p_language in shex_pax_list.language_code%type DEFAULT 'ENG',
                            p_voyage   in shex_tickets.voyage%type,
                            p_subcode  in shex_tickets.tour_subcode%type) return varchar2;
    PROCEDURE SEND_TO_QUEUE(P_PRINTER IN VARCHAR2, P_DESCRIPTION IN VARCHAR2, P_DATA_IN IN CLOB,  	P_DATA_OUT OUT CLOB);
    PROCEDURE BLOB2FILE ( P_DATA IN BLOB, P_DIR_NAME IN VARCHAR2, P_FILE_NAME IN VARCHAR2, P_STATUS OUT NUMBER, P_MSG OUT VARCHAR2);

END SHEX_PRINT_PKG;

/
