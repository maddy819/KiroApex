--------------------------------------------------------
--  DDL for Procedure SHEX_HDR_DTL
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "SBSAPEX"."SHEX_HDR_DTL" is

--begin
  --PROCEDURE tour_dataload IS

 --v_msg            varchar2(200);
 v_hdr_pk         number;
 v_dtl_pk         number;
 v_vendor_pk      number;
 v_tour_type      varchar2(1);
 save_tourcode    shex_tourmstr_hdr.tour_code%type;
 save_toursubcode shex_tourmstr_dtl.tour_subcode%type;

 CURSOR ticket_import IS
  select *
  from   SHEX_TICKET_IMPORT;

BEGIN

 FOR y in ticket_import LOOP

   v_hdr_pk         := null;
   v_dtl_pk         := null;
   save_tourcode    := y.tour_code;
   save_toursubcode := y.tour_subcode;

   begin
   select vendor_pk
   into   v_vendor_pk
   from   SHEX_VENDOR_HDR
   where  vendor_code = y.vendor_id;

   exception when no_data_found
   then
     v_vendor_pk := shex_vendor_hdr_seq.nextval;

     insert into SHEX_VENDOR_HDR
       (vendor_pk,
        vendor_code,
        vendor_name)
     values
       (v_vendor_pk,
        y.vendor_id,
        y.vendor_id||' - Shipstar History Extract');
   commit;
   end;

   begin
   select tour_hdr_pk
   into   v_hdr_pk
   from   SHEX_TOURMSTR_HDR
   where  tour_code = y.tour_code;

   exception when no_data_found
    then

    v_hdr_pk := shex_tourmstr_hdr_seq.nextval;

    if (y.adult_price = '0.00' and y.child_price = '0.00')
    then
       v_tour_type := 'T';
    elsif
       (y.is_tour_transfer = 0 and y.is_tour_shuttle = 0)
    then
       if y.trans_type = 'SE'
       then
          v_tour_type := 'R';
       else
          v_tour_type := 'T';
       end if;
    elsif
       y.is_tour_transfer = 1
    then
       v_tour_type := 'T';
    elsif
       y.is_tour_shuttle = 1
    then
       v_tour_type := 'S';
    end if;

    insert into SHEX_TOURMSTR_HDR
     (tour_hdr_pk,
      tour_code,
      tour_sht_desc,
      tour_long_desc,
      port_code,
      portsuffix,
      portname,
      all_day_yn,
      wheelchair_yn,
      disallow_child_yn,
      tour_type)
   values
     (v_hdr_pk,
      y.tour_code,
      y.tour_description,
      y.tour_description,
      y.port_code,
      null,
      y.port_name,
      decode(nvl(y.is_wheelchair_allowed,0),1,'Y','N'),
      decode(nvl(y.all_day_tour,0),1,'Y','N'),
      decode(nvl(y.adults_only_tour,0),1,'Y','N'),
      v_tour_type);
   commit;
   end;

   begin

   select tour_dtl_pk
   into   v_dtl_pk
   from   SHEX_TOURMSTR_DTL x
   where  x.tour_subcode = y.tour_subcode
   and    x.voyage_no    = y.voyage;

   exception when no_data_found
    then

    v_dtl_pk := shex_tourmstr_dtl_seq.nextval;

    insert into SHEX_TOURMSTR_DTL
    (tour_dtl_pk,
     tour_hdr_pk,
     tour_subcode,
     vendor_pk,
     ship_code,
     voyage_no,
     tour_date,
     cap_req_flag,
     prepaid_yn,
     generic_yn,
     depart_time,
     return_time,
     days_in_port,
     no_of_days,
     day_of_excursion,
     next_tour_buffer,
     is_taxable_yn,
     tax_trans_type,
     tax_rate,
     sales_currency,
     cost_currency,
     init_forex,
     price_forex,
     orig_pax_adult_sp,
     orig_pax_child_sp,
     curr_pax_adult_sp,
     curr_pax_child_sp,
     manual_price_update,
     emp_adult_sp,
     emp_child_sp,
     adult_cost,
     child_cost,
     max_required,
     tour_limit, alarm,
     min_required,
     waitlist_limit,
     no_escorts_allowed,
     tour_status)
  values
    (v_dtl_pk,
     v_hdr_pk,
     y.tour_subcode,
     v_vendor_pk,
     y.ship_code,
     y.voyage,
     to_date(y.tour_date,'mm/dd/yyyy'),
     null, null, null,
     decode(y.depart_time,'0000PM','0000AM',y.depart_time),
     decode(y.return_time,'0000PM','0000AM',y.return_time),
     y.days_in_port,
     null,
     y.day_of_excursion,
     null, null, null, null,
     y.sell_currency,
     y.cost_currency,
     null,
     to_number(y.price_exchange_rate),
     to_number(y.adult_price),
     to_number(y.child_price),
     to_number(y.adult_price),
     to_number(y.child_price),
     null,
     to_number(y.emp_adult_price),
     to_number(y.emp_child_price),
     to_number(y.adult_net_cost),
     to_number(y.child_net_cost),
     y.max_to_sell,
     y.max_to_sell,
     null,
     y.min_to_operate,
     y.waitlist_limit,
     null,
     'A');

    commit;
    end;
 END LOOP;

 exception when others then
   --v_msg := sqlerrm;
  dbms_output.put_line(sqlerrm||' '||save_tourcode ||' - '||save_toursubcode);
--END tour_dataload;

end shex_hdr_dtl;

/
