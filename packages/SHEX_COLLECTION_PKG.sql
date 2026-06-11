--------------------------------------------------------
--  DDL for Package SHEX_COLLECTION_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_COLLECTION_PKG" is

 PROCEDURE create_collection(p_collection_name in varchar2);

 PROCEDURE delete_collection(p_collection_name in varchar2);

 PROCEDURE update_collection_member(p_collection_name in varchar2,
                                     l_seq in number,
                                     l_attr_number in number,
                                     l_attr_value in varchar2);
 PROCEDURE add_collection_member_c5(p_collection_name in varchar2,
                                      l_c001 in varchar2,
                                      l_c002 in varchar2,
                                      l_c003 in varchar2,
                                      l_c004 in varchar2,
                                      l_c005 in varchar2);
 PROCEDURE add_collection_member_c10(p_collection_name in varchar2, --kra2126:test
                                      l_c001 in varchar2,
                                      l_c002 in varchar2,
                                      l_c003 in varchar2,
                                      l_c004 in varchar2,
                                      l_c005 in varchar2,
                                      l_c006 in varchar2,
                                      l_c007 in varchar2,
                                      l_c008 in varchar2,
                                      l_c009 in varchar2,
                                      l_c010 in varchar2);
 PROCEDURE add_collection_member_c15(p_collection_name in varchar2,
                                      l_c001 in varchar2,
                                      l_c002 in varchar2,
                                      l_c003 in varchar2,
                                      l_c004 in varchar2,
                                      l_c005 in varchar2,
                                      l_c006 in varchar2,
                                      l_c007 in varchar2,
                                      l_c008 in varchar2,
                                      l_c009 in varchar2,
                                      l_c010 in varchar2,
                                      l_c011 in varchar2,
                                      l_c012 in varchar2,
                                      l_c013 in varchar2,
                                      l_c014 in varchar2,
                                      l_c015 in varchar2);
end SHEX_COLLECTION_PKG;

/
