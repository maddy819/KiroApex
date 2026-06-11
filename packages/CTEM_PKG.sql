--------------------------------------------------------
--  DDL for Package CTEM_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."CTEM_PKG" is

 PROCEDURE main_proc;

 PROCEDURE updateMainSupplier(p_brand in varchar2);

 PROCEDURE insert_cost_summary(p_brand in varchar2
                              ,p_ship in varchar2
                              ,p_voyage in varchar2
                              --,p_dept in varchar2
                              ,p_begin_date in date
                              ,p_end_date in date
                              ,p_post_date in date);



 PROCEDURE insert_cost_summary_unp(p_brand in varchar2
                                  ,p_ship in varchar2
                                  ,p_voyage in varchar2
                                  ,p_begin_date in date
                                  ,p_end_date in date
                                  ,p_post_date in date);

 FUNCTION isSupplierExists(p_brand in varchar2
                          ,p_suppcode in varchar2) return boolean;

 FUNCTION voyage_lov(p_start_date in date
		                ,p_end_date in date
                    ,p_voyage1 in varchar2
		                ,p_voyage2 in varchar2
		                ,p_voyage3 in varchar2
		                ,p_voyage4 in varchar2
                    ,p_voy in number
		   ) RETURN VARCHAR2;

 --------------------------------------------------------------------------
 --- rnp add/remove selected record to/from collection
 PROCEDURE sel_multiple_rec(p_chkbox in varchar2, p_coll_name in varchar2);


end CTEM_PKG;

/
