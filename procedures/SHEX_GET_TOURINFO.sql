--------------------------------------------------------
--  DDL for Procedure SHEX_GET_TOURINFO
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "SBSAPEX"."SHEX_GET_TOURINFO" (p11_tour_dtl_pk in shex_tourmstr_dtl.tour_dtl_pk%type,
                                               p0_voyage in shex_tourmstr_dtl.voyage_no%type,
                                               p11_tour_hdr_pk in shex_tourmstr_dtl.tour_hdr_pk%type,
                                               p11_voyage_no in varchar2,
                                               p11_portname in out shex_voy_itinerary.voyage_in_port_name%type,
                                       p11_vendor_pk out shex_tourmstr_dtl.vendor_pk%type,
                                       p11_tour_date  out shex_tourmstr_dtl.tour_date%type,
                                       p11_depart_time out shex_tourmstr_dtl.depart_time%type,
                                       p11_return_time out shex_tourmstr_dtl.return_time%type,
                                       p11_days_in_port out shex_tourmstr_dtl.days_in_port%type,
                                       p11_no_of_days out shex_tourmstr_dtl.no_of_days%type,
                                       p11_day_of_excursion out shex_tourmstr_dtl.day_of_excursion%type,
                                       p11_next_tour_buffer out shex_tourmstr_dtl.next_tour_buffer%type,
                                       p11_is_taxable_yn out shex_tourmstr_dtl.is_taxable_yn%type,
                                       p11_tax_trans_type out shex_tourmstr_dtl.tax_trans_type%type,
                                       p11_tax_rate out shex_tourmstr_dtl.tax_rate%type,
                                       p11_sales_currency out shex_tourmstr_dtl.sales_currency%type,
                                       p11_cost_currency out shex_tourmstr_dtl.cost_currency%type,
                                       p11_init_forex out shex_tourmstr_dtl.init_forex%type,
                                       p11_price_forex out shex_tourmstr_dtl.price_forex%type,
                                       p11_curr_pax_adult_sp out shex_tourmstr_dtl.curr_pax_adult_sp%type,
                                       p11_curr_pax_child_sp out shex_tourmstr_dtl.curr_pax_child_sp%type,
                                       p11_orig_pax_adult_sp out shex_tourmstr_dtl.orig_pax_adult_sp%type,
                                       p11_orig_pax_child_sp out shex_tourmstr_dtl.orig_pax_child_sp%type,
                                       p11_emp_adult_sp out shex_tourmstr_dtl.emp_adult_sp%type,
                                       p11_emp_child_sp out shex_tourmstr_dtl.emp_child_sp%type,
                                       p11_adult_cost out shex_tourmstr_dtl.adult_cost%type,
                                       p11_child_cost out shex_tourmstr_dtl.child_cost%type,
                                       p11_max_required out shex_tourmstr_dtl.max_required%type,
                                       p11_tour_limit out shex_tourmstr_dtl.tour_limit%type,
                                       p11_alarm out shex_tourmstr_dtl.alarm%type,
                                       p11_min_required out shex_tourmstr_dtl.min_required%type,
                                       p11_waitlist_limit out shex_tourmstr_dtl.waitlist_limit%type,
                                       p11_no_escorts_allowed out shex_tourmstr_dtl.no_escorts_allowed%type,
                                       p11_employee_disc_rate out shex_tourmstr_dtl.employee_disc_rate%type,
                                       p11_tour_hdr_desc out shex_tourmstr_hdr.tour_long_desc%type,
                                       p11_all_day_yn out shex_tourmstr_hdr.all_day_yn%type,
                                       p11_language_code out shex_tourmstr_dtl.language_code%type,
                                       p11_hh_depart  out varchar2,
                                       p11_mi_depart  out varchar2,
                                       p11_am_pm_depart  out varchar2,
                                       p11_hh_return  out varchar2,
                                       p11_mi_return  out varchar2,
                                       p11_am_pm_return out varchar2,
                                       p11_tour_subcode out shex_tourmstr_dtl.tour_subcode%type,
                                       p11_wheelchair_yn out shex_tourmstr_hdr.wheelchair_yn%type,
                                       p11_disallow_child_yn out shex_tourmstr_hdr.disallow_child_yn%type,
                                       p11_special_flag out varchar2

                                     ) is

 l_next_letter varchar2(1);
 l_date date;
 l_rate number;
 l_emp_adult number;
 l_emp_child number;
 l_base_price number;
 l_cur_price number;
 l_ori_price number;

 /*p11_tour_subcode shex_tourmstr_dtl.tour_subcode%type;
 p11_vendor_pk shex_tourmstr_dtl.vendor_pk%type;
 p11_tour_date  shex_tourmstr_dtl.tour_date%type;
 p11_depart_time shex_tourmstr_dtl.depart_time%type;
 p11_return_time shex_tourmstr_dtl.return_time%type;
 p11_days_in_port shex_tourmstr_dtl.days_in_port%type;
 p11_no_of_days shex_tourmstr_dtl.no_of_days%type;
 p11_day_of_excursion shex_tourmstr_dtl.day_of_excursion%type;
 p11_next_tour_buffer shex_tourmstr_dtl.next_tour_buffer%type;
 p11_is_taxable_yn shex_tourmstr_dtl.is_taxable_yn%type;
 p11_tax_trans_type shex_tourmstr_dtl.tax_trans_type%type;
 p11_tax_rate shex_tourmstr_dtl.tax_rate%type;
 p11_sales_currency shex_tourmstr_dtl.sales_currency%type;
 p11_cost_currency shex_tourmstr_dtl.cost_currency%type;
 p11_init_forex shex_tourmstr_dtl.init_forex%type;
 p11_price_forex shex_tourmstr_dtl.price_forex%type;
 p11_curr_pax_adult_sp shex_tourmstr_dtl.curr_pax_adult_sp%type;
 p11_curr_pax_child_sp shex_tourmstr_dtl.curr_pax_child_sp%type;
 p11_orig_pax_adult_sp shex_tourmstr_dtl.orig_pax_adult_sp%type;
 p11_orig_pax_child_sp shex_tourmstr_dtl.orig_pax_child_sp%type;
 p11_emp_adult_sp shex_tourmstr_dtl.emp_adult_sp%type;
 p11_emp_child_sp shex_tourmstr_dtl.emp_child_sp%type;
 p11_adult_cost shex_tourmstr_dtl.adult_cost%type;
 p11_child_cost shex_tourmstr_dtl.child_cost%type;
 p11_max_required shex_tourmstr_dtl.max_required%type;
 p11_tour_limit shex_tourmstr_dtl.tour_limit%type;
 p11_alarm shex_tourmstr_dtl.alarm%type;
 p11_min_required shex_tourmstr_dtl.min_required%type;
 p11_waitlist_limit shex_tourmstr_dtl.waitlist_limit%type;
 p11_no_escorts_allowed shex_tourmstr_dtl.no_escorts_allowed%type;
 p11_employee_disc_rate shex_tourmstr_dtl.employee_disc_rate%type;
 p11_portname shex_tourmstr_hdr.portname%type;
 p11_tour_hdr_desc shex_tourmstr_dtl.tour_hdr_pk%type;
 p11_all_day_yn shex_tourmstr_hdr.all_day_yn%type;
 p11_language_code shex_tourmstr_dtl.language_code%type;

 p11_wheelchair_yn shex_tourmstr_hdr.wheelchair_yn%type;
 p11_disallow_child_yn shex_tourmstr_hdr.disallow_child_yn%type;*/


  function get_dates(p_voy in varchar2, p_tour_subcode in varchar2) return date is
   begin
    select trunc(voyage_Day_Date) into l_date
      from shex_voy_itinerary
     where voyage_no=p_voy
       and substr(voyage_in_port_code,1,3)=substr(p_tour_subcode ,1,3)
       and rownum=1
      order by voyage_day desc;
    return l_date;
   EXCEPTION WHEN NO_DATA_FOUND THEN
     RETURN NULL;
   end;

BEGIN

if p11_tour_dtl_pk IS NULL THEN

     p11_tour_subcode := shex_subcode_letter(p0_voyage,p11_tour_hdr_pk);
     select
         vendor_pk,
         (select trunc(max(to_DATE(substr(voyage_day_date,1,10),'MM/DD/YYYY')))
            from shex_voy_itinerary
           where voyage_no=p11_voyage_no
             and voyage_in_port_name=p11_portname
             ) tour_date,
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
         price_forex ,
         nvl(curr_pax_adult_sp,0)  ,
         nvl(curr_pax_child_sp,0) ,
         nvl(orig_pax_adult_sp,0)  ,
         nvl(orig_pax_child_sp,0)  ,
         nvl(SHEX_NEW_EMPL_PRICE(p0_voyage,tour_subcode, nvl(get_param('EMPL_DISCOUNT_RATE'),0), nvl(orig_pax_adult_sp,0),nvl(curr_pax_adult_sp,0),nvl(adult_cost,0)),0)  ,
         nvl(SHEX_NEW_EMPL_PRICE(p0_voyage,tour_subcode, nvl(get_param('EMPL_DISCOUNT_RATE'),0), nvl(orig_pax_child_sp,0),nvl(curr_pax_child_sp,0),nvl(child_cost,0)),0) ,
         nvl(adult_cost,0)  ,
         nvl(child_cost,0)  ,
         max_required,
         tour_limit,
         alarm,
         min_required,
         waitlist_limit,
         no_escorts_allowed,
         nvl(employee_disc_rate,to_number(get_param('EMPL_DISCOUNT_RATE'))),
         (select portname from shex_tourmstr_hdr where tour_hdr_pk = p11_tour_hdr_pk) portname,
         (select tour_long_desc from shex_tourmstr_hdr where tour_hdr_pk = p11_tour_hdr_pk) hdr_desc,
         (select all_day_yn from shex_tourmstr_hdr where tour_hdr_pk = p11_tour_hdr_pk) all_day_yn,
         language_code
    into
         p11_vendor_pk,
         p11_tour_date ,
         p11_depart_time,
         p11_return_time,
         p11_days_in_port,
         p11_no_of_days,
         p11_day_of_excursion,
         p11_next_tour_buffer,
         p11_is_taxable_yn,
         p11_tax_trans_type,
         p11_tax_rate,
         p11_sales_currency,
         p11_cost_currency,
         p11_init_forex,
         p11_price_forex,
         p11_curr_pax_adult_sp,
         p11_curr_pax_child_sp,
         p11_orig_pax_adult_sp,
         p11_orig_pax_child_sp,
         p11_emp_adult_sp,
         p11_emp_child_sp,
         p11_adult_cost,
         p11_child_cost,
         p11_max_required,
         p11_tour_limit,
         p11_alarm,
         p11_min_required,
         p11_waitlist_limit,
         p11_no_escorts_allowed,
         p11_employee_disc_rate,
         p11_portname,
         p11_tour_hdr_desc,
         p11_all_day_yn,
         p11_language_code

    from (select row_number() over(order by tour_subcode desc) rn,
                 dtl.*
            from shex_tourmstr_dtl dtl
          where tour_hdr_pk = p11_tour_hdr_pk
            and voyage_no=p0_voyage --- 7/8 rnp to skip tour subcode 7th char by voyage
            and substr(tour_subcode,7,1) != 'S'  ---- S is exclusive for Special tour
)
   where rn = 1;

   if p11_all_day_yn='Y' then
    p11_depart_time:='0000AM';
    p11_return_time:='0000AM';
   end if;

   l_cur_price := nvl(to_number(p11_curr_pax_adult_sp),0);
   l_ori_price := nvl(to_number(p11_orig_pax_adult_sp), to_number(p11_curr_pax_adult_sp));
   ---l_base_price :=least( nvl(l_ori_price,l_cur_price), l_cur_price); -- rnp disabled 2/11/2025
	 l_base_price :=l_cur_price;  --- rnp 2/11/2025

   --- rnp 7/4/2018
   if nvl(l_base_price,0)!=0 then
    p11_employee_disc_rate:=round((1-(nvl(to_number(p11_emp_adult_sp),0)/l_base_price))*100);
   else
    p11_employee_disc_rate:=to_number(get_param('EMPL_DISCOUNT_RATE'));
   end if;

   if nvl(p11_special_flag,'N') = 'N' then
    p11_special_flag := 'N';
   end if;

 END IF;

EXCEPTION

  when no_data_found then
    declare
      l_tour_dtl_pk shex_tourmstr_dtl.tour_dtl_pk%type;
    BEGIN

      select tour_code || 'A',
             portname, all_day_yn,
             wheelchair_yn, disallow_child_yn
        into p11_tour_subcode, p11_portname, p11_all_day_yn,
             p11_wheelchair_yn, p11_disallow_child_yn
        from shex_tourmstr_hdr
       where tour_hdr_pk = p11_tour_hdr_pk;

      select max(trunc(voyage_day_date)) into p11_TOUR_DATE
        from shex_voy_itinerary
       where voyage_no=p0_voyage
         and voyage_in_port_name=p11_portname;

      p11_tour_date := get_dates(p11_voyage_no, p11_tour_subcode);

      if nvl(p11_special_flag,'N') = 'N' then
       p11_special_flag := 'N';
      end if;

      select tour_dtl_pk into l_tour_dtl_pk
        from (select tour_dtl_pk, max(tour_date)
                from shex_tourmstr_v v
               where portname=p11_portname
                 and tour_subcode=p11_tour_subcode
               group by tour_dtl_pk
               order by 2 desc) x
       where rownum=1;

       select depart_time, return_time, vendor_pk, days_in_port,
         no_of_days,  day_of_excursion,  next_tour_buffer,
         is_taxable_yn, tax_trans_type,  tax_rate,
         sales_currency, decode(cost_currency,null,sales_currency,cost_currency),
         init_forex,  price_forex,
         curr_pax_adult_sp, curr_pax_child_sp, orig_pax_adult_sp ,orig_pax_child_sp,
         SHEX_NEW_EMPL_PRICE(p0_voyage,tour_subcode, nvl(to_number(get_param('EMPL_DISCOUNT_RATE')),0), nvl(orig_pax_adult_sp,0),nvl(curr_pax_adult_sp,0),nvl(adult_cost,0)),
         SHEX_NEW_EMPL_PRICE(p0_voyage,tour_subcode, nvl(to_number(get_param('EMPL_DISCOUNT_RATE')),0), nvl(orig_pax_child_sp,0),nvl(curr_pax_child_sp,0),nvl(child_cost,0)),
         adult_cost, child_cost,
         max_required, tour_limit, alarm, min_required, waitlist_limit, no_escorts_allowed,
         to_number(get_param('EMPL_DISCOUNT_RATE')),
         language_code
       into p11_depart_time,
            p11_return_time,
            p11_vendor_pk,
            p11_days_in_port,
            p11_no_of_days,
            p11_day_of_excursion,
            p11_next_tour_buffer,
            p11_is_taxable_yn,
            p11_tax_trans_type,
            p11_tax_rate,
            p11_sales_currency,
            p11_cost_currency,
            p11_init_forex,
            p11_price_forex,
            p11_curr_pax_adult_sp,
            p11_curr_pax_child_sp,
            p11_orig_pax_adult_sp,
            p11_orig_pax_child_sp,
            p11_emp_adult_sp,
            p11_emp_child_sp,
            p11_adult_cost,
            p11_child_cost,
            p11_max_required,
            p11_tour_limit,
            p11_alarm,
            p11_min_required,
            p11_waitlist_limit,
            p11_no_escorts_allowed,
            p11_employee_disc_rate,
            p11_language_code
       from shex_tourmstr_dtl
    where tour_dtl_pk= l_tour_dtl_pk;


   l_cur_price := nvl(to_number(p11_curr_pax_adult_sp),0);
   l_ori_price := nvl(to_number(p11_orig_pax_adult_sp), to_number(p11_curr_pax_adult_sp));
   l_base_price :=least( nvl(l_ori_price,l_cur_price), l_cur_price);

      --- rnp 7/4/2018
   if nvl(l_base_price,0)!=0 then
   p11_employee_disc_rate:=round((1-(nvl(to_number(p11_emp_adult_sp),0)/l_base_price))*100);
   else
   p11_employee_disc_rate:=to_number(get_param('EMPL_DISCOUNT_RATE'));
   end if;

     exception when no_data_found then
      p11_depart_time := '0000AM';
      p11_return_time := '0000AM';
      p11_days_in_port := null;
      p11_no_of_days := null;
      p11_day_of_excursion := null;
      p11_next_tour_buffer := null;
      p11_is_taxable_yn := null;
      p11_tax_trans_type := null;
      p11_tax_rate := null;
      p11_sales_currency := null;
      p11_cost_currency := null;
      p11_init_forex := null;
      p11_price_forex := null;
      p11_curr_pax_adult_sp := null;
      p11_curr_pax_child_sp := null;
      p11_orig_pax_adult_sp := null;
      p11_orig_pax_child_sp := null;
      p11_adult_cost := null;
      p11_child_cost := null;
      p11_max_required := null;
      p11_tour_limit := null;
      p11_alarm := null;
      p11_min_required := null;
      p11_waitlist_limit := null;
      p11_no_escorts_allowed := null;
      p11_employee_disc_rate := null;
      p11_hh_depart := null;
      p11_mi_depart := null;
      p11_am_pm_depart := null;
      p11_hh_return := null;
      p11_mi_return := null;
      p11_am_pm_return := null;
      p11_language_code:=null;

    when others then
      p11_tour_subcode := null;
      p11_portname := null;

    END;


END;

/
