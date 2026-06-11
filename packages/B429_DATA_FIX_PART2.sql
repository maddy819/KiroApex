--------------------------------------------------------
--  DDL for Package B429_DATA_FIX_PART2
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."B429_DATA_FIX_PART2" is
 procedure check_shipstar_record(p_charged_to in varchar2,
                                p_tour_subcode in varchar2, p_ticket_type in varchar2,
                                p_amount number, 
                                p_count number);
 procedure main_process;                                
end B429_DATA_FIX_PART2 ;

/
