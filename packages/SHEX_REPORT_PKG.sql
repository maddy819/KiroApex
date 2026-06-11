--------------------------------------------------------
--  DDL for Package SHEX_REPORT_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_REPORT_PKG" is

  -- Author  : PC03526
  -- Created : 5/12/2014 5:40:08 PM
  -- Purpose : For Report Summary Counts

  PROCEDURE summary_of_rollsheet(p_voyage        in varchar2,
                                 p_sel_port      in varchar2,
                                 p_sel_tour      in varchar2,
                                 p_sel_ts        in varchar2,
                                 p_custom_search in varchar2,
                                 p_escort        in varchar2,
                                 p_special_req   in varchar2); --03182015

  PROCEDURE summary_of_MailMerge(p_voyage        in varchar2,
                                 p_sel_port      in varchar2,
                                 p_sel_tour      in varchar2,
                                 p_sel_ts        in varchar2,
                                 p_custom_search in varchar2); --03182015

  PROCEDURE summary_of_tour_availability(p_voyage        in varchar2,
                                         p_sel_port      in varchar2,
                                         p_sel_tour      in varchar2,
                                         p_sel_ts        in varchar2,
                                         p_sel_vendor    in varchar2,
                                         p_custom_search in varchar2);

  PROCEDURE summary_of_tour_availability2(p_voyage        in varchar2,
                                          p_sel_port      in varchar2,
                                          p_sel_tour      in varchar2,
                                          p_sel_ts        in varchar2,
                                          p_sel_vendor    in varchar2,
                                          p_custom_search in varchar2);

  PROCEDURE summary_of_sales_transactions(p_voyage        in varchar2,
                                          p_sel_port      in varchar2,
                                          p_sel_tour      in varchar2,
                                          p_sel_ts        in varchar2,
                                          p_sel_vendor    in varchar2,
                                          p_custom_search in varchar2,
                                          p_trn_source    in varchar2);

  Function summary_of_sales_trans_count(p_voyage        in varchar2,
                                        p_sel_port      in varchar2,
                                        p_sel_tour      in varchar2,
                                        p_sel_ts        in varchar2,
                                        p_sel_vendor    in varchar2,
                                        p_custom_search in varchar2,
                                        p_trn_source    in varchar2,
                                        p_bkng_status   in varchar2)
    return number;

  PROCEDURE summary_of_sales_summary(p_voyage        in varchar2,
                                     p_sel_port      in varchar2,
                                     p_sel_tour      in varchar2,
                                     p_sel_ts        in varchar2,
                                     p_sel_vendor    in varchar2,
                                     p_custom_search in varchar2);

  Function summary_of_posting_count(p_voyage         in varchar2,
                                    p_POSTING_STATUS in varchar2,
                                    p_custom_search  in varchar2,
                                    p_source        in varchar2)
    return number;

  Procedure summary_of_posting(p_voyage        in varchar2,
                               p_custom_search in varchar2,
                               p_source        in varchar2);

  Function summary_of_pax_cabin_count(p_voyage        in varchar2,
                                      P_CABIN_STATUS  in varchar2,
                                      p_custom_search in varchar2,
                                      p_booked_flag   in number)
    return number;

  Procedure summary_of_pax_cabin(p_voyage        in varchar2,
                                 p_custom_search in varchar2,
                                 p_booked_flag   in number);

end SHEX_REPORT_PKG;

/
