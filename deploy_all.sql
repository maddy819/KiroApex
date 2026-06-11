-- ============================================================
-- SHOREX INVOICE SYSTEM - Full Deployment Script
-- Schema: SBSAPEX
-- Database: Oracle
-- 
-- Run this script in SQL*Plus or SQLcl:
--   @database/deploy_all.sql
--
-- DEPLOYMENT ORDER:
--   1. Sequences
--   2. Tables
--   3. Indexes
--   4. Constraints
--   5. Foreign Keys
--   6. Views
--   7. Materialized Views
--   8. Functions
--   9. Procedures
--  10. Packages
--  11. Triggers
-- ============================================================

SET ECHO ON
SET DEFINE OFF
WHENEVER SQLERROR CONTINUE

PROMPT ========================================
PROMPT  Step 1: Creating Sequences
PROMPT ========================================
@@sequences/*.sql

PROMPT ========================================
PROMPT  Step 2: Creating Tables
PROMPT ========================================
@@tables/*.sql

PROMPT ========================================
PROMPT  Step 3: Creating Indexes
PROMPT ========================================
@@indexes/*.sql

PROMPT ========================================
PROMPT  Step 4: Creating Constraints
PROMPT ========================================
@@constraints/*.sql

PROMPT ========================================
PROMPT  Step 5: Creating Foreign Keys
PROMPT ========================================
@@foreign_keys/*.sql

PROMPT ========================================
PROMPT  Step 6: Creating Views
PROMPT ========================================
@@views/*.sql

PROMPT ========================================
PROMPT  Step 7: Creating Materialized Views
PROMPT ========================================
@@materialized_views/*.sql

PROMPT ========================================
PROMPT  Step 8: Creating Functions
PROMPT ========================================
@@functions/*.sql

PROMPT ========================================
PROMPT  Step 9: Creating Procedures
PROMPT ========================================
@@procedures/*.sql

PROMPT ========================================
PROMPT  Step 10: Creating Packages
PROMPT ========================================
@@packages/*.sql

PROMPT ========================================
PROMPT  Step 11: Creating Triggers
PROMPT ========================================
@@triggers/*.sql

PROMPT ========================================
PROMPT  Deployment Complete!
PROMPT ========================================

-- Show any invalid objects
SELECT object_name, object_type, status
  FROM user_objects
 WHERE status = 'INVALID'
 ORDER BY object_type, object_name;
