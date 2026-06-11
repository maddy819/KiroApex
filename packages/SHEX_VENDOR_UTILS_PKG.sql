--------------------------------------------------------
--  DDL for Package SHEX_VENDOR_UTILS_PKG
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SHEX_VENDOR_UTILS_PKG" IS

  -- Author  : JGRACIA
  -- Created : 5/10/2016 11:11:11 AM
  -- Purpose : Utilities to update Shorex vendor tables
  -- Modified: 2016-11-28
  -- Version:  1.2
  -- © 2016 Holland America Group

  -- Public type declarations
  SUBTYPE t_email IS shex_vendor_hdr.xplore_email_address%TYPE;
  SUBTYPE t_vendcode IS shex_vendor_hdr.vendor_code%TYPE;
  TYPE TStringArray IS TABLE OF t_email;

  -- Public constant declarations

  -- Public function and procedure declarations
  -------------------------------------------------------------------
  FUNCTION EvalEmail(p_vendor_code IN t_vendcode) RETURN t_email;

  -------------------------------------------------------------------
  PROCEDURE CleanVendorImportTable;

   -------------------------------------------------------------------
  PROCEDURE MergeShipBoardVendorInfo;

---------------------------------------------------------------------
END shex_vendor_utils_pkg;

/
