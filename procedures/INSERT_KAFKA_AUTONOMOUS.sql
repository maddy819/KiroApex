--------------------------------------------------------
--  DDL for Procedure INSERT_KAFKA_AUTONOMOUS
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "SBSAPEX"."INSERT_KAFKA_AUTONOMOUS" (
    p_voyage_no    IN VARCHAR2,
    p_tour_subcode IN VARCHAR2
) IS
    PRAGMA AUTONOMOUS_TRANSACTION;
BEGIN
    INSERT INTO kafka_sales_tour (
        voyage_no,
        tour_subcode,
        ticket_type,
        tour_or_port,
        type
    )
    VALUES (
        p_voyage_no,
        p_tour_subcode,
        NULL,
        NULL,
        'U'
    );
    COMMIT;
END insert_kafka_autonomous;

/
