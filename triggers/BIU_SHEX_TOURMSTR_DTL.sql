--------------------------------------------------------
--  DDL for Trigger BIU_SHEX_TOURMSTR_DTL
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE TRIGGER "SBSAPEX"."BIU_SHEX_TOURMSTR_DTL" 
  before insert or update on  "SHEX_TOURMSTR_DTL"
  for each row

declare
  p_type varchar2(1);
  p_table_desc varchar2(100);

begin
  select nvl(comments,'Tour Master Details') into p_table_desc
    from all_tab_comments
   where table_name='SHEX_TOURMSTR_DTL';

  if inserting then
    :NEW.Created_Date := sysdate;
    :NEW.Created_By := NVL(v('APP_USER'), USER);
    if substr(:NEW.depart_time,1,4)='0000' then
     :NEW.DEPART_DATE:=:NEW.tour_date; --to_date(to_char(:NEW.tour_date, 'MM/DD/YYYY') || ' ' || '1201 AM','MM/DD/YYYY HHMIAM');
    else
     :NEW.DEPART_DATE:=to_date(to_char(:NEW.tour_date, 'MM/DD/YYYY') || ' ' || :NEW.depart_time,'MM/DD/YYYY HHMIAM');
    end if;
    if substr(:NEW.return_time,1,4)='0000' then
     :NEW.RETURN_DATE:=:NEW.tour_date; --to_date(to_char(:NEW.tour_date, 'MM/DD/YYYY') || ' ' || '1159 PM','MM/DD/YYYY HHMIAM');
    else
     :NEW.RETURN_DATE:=to_date(to_char(:NEW.tour_date, 'MM/DD/YYYY') || ' ' || :NEW.return_time,'MM/DD/YYYY HHMIAM');
    end if;

    if :NEW."TOUR_DTL_PK" is null then
      select "SHEX_TOURMSTR_DTL_SEQ".nextval into :NEW."TOUR_DTL_PK" from dual;
    end if;
    p_type:='I';
  end if;

  if updating then
    :NEW.Last_Updated_Date := sysdate;
    :NEW.Last_Updated_By := NVL(v('APP_USER'), USER);

    if substr(:NEW.depart_time,1,4)='0000' then
     :NEW.DEPART_DATE:=:NEW.tour_date;--to_date(to_char(:NEW.tour_date, 'MM/DD/YYYY') || ' ' || '1201 AM','MM/DD/YYYY HHMIAM');
    else
     :NEW.DEPART_DATE:=to_date(to_char(:NEW.tour_date, 'MM/DD/YYYY') || ' ' || :NEW.depart_time,'MM/DD/YYYY HHMIAM');
    end if;
    if substr(:NEW.return_time,1,4)='0000' then
     :NEW.RETURN_DATE:=:NEW.tour_date; --to_date(to_char(:NEW.tour_date, 'MM/DD/YYYY') || ' ' || '1159 PM','MM/DD/YYYY HHMIAM');
    else
     :NEW.RETURN_DATE:=to_date(to_char(:NEW.tour_date, 'MM/DD/YYYY') || ' ' || :NEW.return_time,'MM/DD/YYYY HHMIAM');
    end if;
    p_type:='U';
  end if;

  /*--shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'TOUR_DTL_PK',:OLD.TOUR_DTL_PK,:NEW.TOUR_DTL_PK,:OLD.TOUR_DTL_PK);
  --shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'TOUR_HDR_PK',:OLD.TOUR_HDR_PK,:NEW.TOUR_HDR_PK,:OLD.TOUR_DTL_PK);
  --shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'TOUR_SUBCODE',:OLD.TOUR_SUBCODE,:NEW.TOUR_SUBCODE,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'VENDOR_PK',:OLD.VENDOR_PK,:NEW.VENDOR_PK,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'SHIP_CODE',:OLD.SHIP_CODE,:NEW.SHIP_CODE,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'VOYAGE_NO',:OLD.VOYAGE_NO,:NEW.VOYAGE_NO,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'TOUR_DATE',:OLD.TOUR_DATE,:NEW.TOUR_DATE,:OLD.TOUR_DTL_PK);
  --shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'CAP_REQ_FLAG',:OLD.CAP_REQ_FLAG,:NEW.CAP_REQ_FLAG,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'PREPAID_YN',:OLD.PREPAID_YN,:NEW.PREPAID_YN,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'GENERIC_YN',:OLD.GENERIC_YN,:NEW.GENERIC_YN,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'DEPART_TIME',:OLD.DEPART_TIME,:NEW.DEPART_TIME,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'RETURN_TIME',:OLD.RETURN_TIME,:NEW.RETURN_TIME,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'DAYS_IN_PORT',:OLD.DAYS_IN_PORT,:NEW.DAYS_IN_PORT,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'NO_OF_DAYS',:OLD.NO_OF_DAYS,:NEW.NO_OF_DAYS,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'DAY_OF_EXCURSION',:OLD.DAY_OF_EXCURSION,:NEW.DAY_OF_EXCURSION,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'NEXT_TOUR_BUFFER',:OLD.NEXT_TOUR_BUFFER,:NEW.NEXT_TOUR_BUFFER,:OLD.TOUR_DTL_PK);
  --shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'IS_TAXABLE_YN',:OLD.IS_TAXABLE_YN,:NEW.IS_TAXABLE_YN,:OLD.TOUR_DTL_PK);
  --shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'TAX_TRANS_TYPE',:OLD.TAX_TRANS_TYPE,:NEW.TAX_TRANS_TYPE,:OLD.TOUR_DTL_PK);
  --shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'TAX_RATE',:OLD.TAX_RATE,:NEW.TAX_RATE,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'SALES_CURRENCY',:OLD.SALES_CURRENCY,:NEW.SALES_CURRENCY,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'COST_CURRENCY',:OLD.COST_CURRENCY,:NEW.COST_CURRENCY,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'INIT_FOREX',:OLD.INIT_FOREX,:NEW.INIT_FOREX,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'PRICE_FOREX',:OLD.PRICE_FOREX,:NEW.PRICE_FOREX,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'ORIG_PAX_ADULT_SP',:OLD.ORIG_PAX_ADULT_SP,:NEW.ORIG_PAX_ADULT_SP,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'ORIG_PAX_CHILD_SP',:OLD.ORIG_PAX_CHILD_SP,:NEW.ORIG_PAX_CHILD_SP,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'CURR_PAX_ADULT_SP',:OLD.CURR_PAX_ADULT_SP,:NEW.CURR_PAX_ADULT_SP,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'CURR_PAX_CHILD_SP',:OLD.CURR_PAX_CHILD_SP,:NEW.CURR_PAX_CHILD_SP,:OLD.TOUR_DTL_PK);
  --shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'MANUAL_PRICE_UPDATE',:OLD.MANUAL_PRICE_UPDATE,:NEW.MANUAL_PRICE_UPDATE,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'EMP_ADULT_SP',:OLD.EMP_ADULT_SP,:NEW.EMP_ADULT_SP,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'EMP_CHILD_SP',:OLD.EMP_CHILD_SP,:NEW.EMP_CHILD_SP,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'ADULT_COST',:OLD.ADULT_COST,:NEW.ADULT_COST,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'CHILD_COST',:OLD.CHILD_COST,:NEW.CHILD_COST,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'MAX_REQUIRED',:OLD.MAX_REQUIRED,:NEW.MAX_REQUIRED,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'TOUR_LIMIT',:OLD.TOUR_LIMIT,:NEW.TOUR_LIMIT,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'ALARM',:OLD.ALARM,:NEW.ALARM,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'MIN_REQUIRED',:OLD.MIN_REQUIRED,:NEW.MIN_REQUIRED,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'WAITLIST_LIMIT',:OLD.WAITLIST_LIMIT,:NEW.WAITLIST_LIMIT,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'NO_ESCORTS_ALLOWED',:OLD.NO_ESCORTS_ALLOWED,:NEW.NO_ESCORTS_ALLOWED,:OLD.TOUR_DTL_PK);
  --shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'CREATED_BY',:OLD.CREATED_BY,:NEW.CREATED_BY);
  --shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'CREATED_DATE',:OLD.CREATED_DATE,:NEW.CREATED_DATE);
  --shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'LAST_UPDATED_BY',:OLD.LAST_UPDATED_BY,:NEW.LAST_UPDATED_BY);
  --shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'LAST_UPDATED_DATE',:OLD.LAST_UPDATED_DATE,:NEW.LAST_UPDATED_DATE);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'EMPLOYEE_DISC_RATE',:OLD.EMPLOYEE_DISC_RATE,:NEW.EMPLOYEE_DISC_RATE,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'ACTUAL_ADULT_ATTD',:OLD.ACTUAL_ADULT_ATTD,:NEW.ACTUAL_ADULT_ATTD,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'ACTUAL_CHILD_ATTD',:OLD.ACTUAL_CHILD_ATTD,:NEW.ACTUAL_CHILD_ATTD,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'DEPART_DATE',:OLD.DEPART_DATE,:NEW.DEPART_DATE,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'RETURN_DATE',:OLD.RETURN_DATE,:NEW.RETURN_DATE,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'CHILD_BREAKAGE',:OLD.CHILD_BREAKAGE,:NEW.CHILD_BREAKAGE,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'ADULT_BREAKAGE',:OLD.ADULT_BREAKAGE,:NEW.ADULT_BREAKAGE,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'CHILD_TOTCOST',:OLD.CHILD_TOTCOST,:NEW.CHILD_TOTCOST,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'ADULT_TOTCOST',:OLD.ADULT_TOTCOST,:NEW.ADULT_TOTCOST,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'CHILD_ACTSALES',:OLD.CHILD_ACTSALES,:NEW.CHILD_ACTSALES,:OLD.TOUR_DTL_PK);
  shex_log_audit(p_type,'SHEX_TOURMSTR_DTL',p_table_desc,'ADULT_ACTSALES',:OLD.ADULT_ACTSALES,:NEW.ADULT_ACTSALES,:OLD.TOUR_DTL_PK);*/

end;
/
ALTER TRIGGER "SBSAPEX"."BIU_SHEX_TOURMSTR_DTL" ENABLE;
