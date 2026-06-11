--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_BOOKING_QUEUE
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_BOOKING_QUEUE" 
  before insert or update on  "SHEX_BOOKING_QUEUE"
  for each row

declare
  p_type varchar2(1);
  p_table_desc varchar2(100);

begin

  select nvl(comments,'Booking Queue') into p_table_desc
    from all_tab_comments
   where table_name='SHEX_BOOKING_QUEUE';

  if inserting then
    :NEW.Created_Date := sysdate;
    :NEW.Created_By := NVL(v('APP_USER'), USER);

    if :NEW."QUEUE_PK" is null then
      select "SHEX_BOOKING_QUEUE_SEQ".nextval into :NEW."QUEUE_PK" from dual;
    end if;
    p_type:='I';
  end if;

  if updating then
    :NEW.Updated_Date := sysdate;
    :NEW.Updated_By := NVL(v('APP_USER'), USER);
    p_type:='U';
    

  end if;

  shex_log_audit(p_type,'SHEX_BOOKING_QUEUE',p_table_desc,'BATCH_STATUS_CODE',:OLD.BATCH_STATUS_CODE,:NEW.BATCH_STATUS_CODE,:NEW.QUEUE_PK);

end;
/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_BOOKING_QUEUE" ENABLE;
