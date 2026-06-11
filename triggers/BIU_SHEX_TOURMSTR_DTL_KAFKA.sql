--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_TOURMSTR_DTL_KAFKA
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_TOURMSTR_DTL_KAFKA" 
AFTER UPDATE OF 
    DEPART_TIME,
    RETURN_TIME,
    MAX_REQUIRED,
    WAITLIST_LIMIT,
    MIN_REQUIRED,
    NO_ESCORTS_ALLOWED
ON SHEX_TOURMSTR_DTL
FOR EACH ROW
DECLARE
    l_call_needed BOOLEAN := FALSE;
BEGIN

    IF NVL(:OLD.DEPART_TIME, 'X')       != NVL(:NEW.DEPART_TIME, 'X')
    OR NVL(:OLD.RETURN_TIME, 'X')       != NVL(:NEW.RETURN_TIME, 'X')
    OR NVL(:OLD.MAX_REQUIRED, -1)       != NVL(:NEW.MAX_REQUIRED, -1)
    OR NVL(:OLD.WAITLIST_LIMIT, -1)     != NVL(:NEW.WAITLIST_LIMIT, -1)
    OR NVL(:OLD.MIN_REQUIRED, -1)       != NVL(:NEW.MIN_REQUIRED, -1)
    OR NVL(:OLD.NO_ESCORTS_ALLOWED, -1) != NVL(:NEW.NO_ESCORTS_ALLOWED, -1)
    OR NVL(:OLD.CURR_PAX_CHILD_SP, -1) != NVL(:NEW.CURR_PAX_CHILD_SP, -1)
    OR NVL(:OLD.CURR_PAX_ADULT_SP, -1) != NVL(:NEW.CURR_PAX_ADULT_SP, -1)
    OR :OLD.TOUR_DATE                   !=  :NEW.TOUR_DATE
    THEN
        l_call_needed := TRUE;
    END IF;

    IF l_call_needed THEN

        -- 1. INSERT into kafka_sales_tour committed immediately
        insert_kafka_autonomous(
            p_voyage_no    => :NEW.voyage_no,
            p_tour_subcode => :NEW.tour_subcode
        );

        -- 2. Schedule one-time API call after main transaction commits
        -- schedule_kafka_api_call();

    END IF;

END;
/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_TOURMSTR_DTL_KAFKA" ENABLE;
