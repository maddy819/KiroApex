--------------------------------------------------------
--  DDL for Function SHEX_GET_TOUR_PRICE
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."SHEX_GET_TOUR_PRICE" (p_voyage in varchar2,
                                               p_tour_dtl_pk in number,
                                               p_booking_no in varchar2)
   RETURN NUMBER IS

/*******************************************************************************
    Description : Return tour sale price
  *******************************************************************************/

    child_age_restriction number;

    l_age               number;
    l_curr_pax_adult_sp number;
    l_curr_pax_child_sp number;
    l_emp_adult_sp      number;
    l_emp_child_sp      number;
    l_tour_date         shex_tourmstr_dtl.tour_date%type;
    l_birth_date        shex_pax_list.birth_date%type;
    l_status            shex_pax_list.pax_status%type;
    l_ticket_type       shex_tour_sales_hdr.ticket_type%type;
    l_sale_price        shex_tour_sales_hdr.sale_price%type;
    l_tour_ok varchar2(1);
    l_pax_ok varchar2(1);

    tour_not_found exception;
    pax_not_found exception;

BEGIN
  child_age_restriction:=to_number(get_param('CHILD_AGE_RESTRICTION'));

  begin
   select tour_date, 
	        curr_pax_adult_sp, curr_pax_child_sp, 
	        curr_pax_adult_sp, curr_pax_child_sp, 
	        /*emp_adult_sp, emp_child_sp,*/  --- empl disc is being applied in shipstar 3/14/2025
					'Y'
     into l_tour_date, l_curr_pax_adult_sp, l_curr_pax_child_sp, l_emp_adult_sp, l_emp_child_sp,l_tour_ok
     from shex_tourmstr_dtl
    where voyage_no=p_voyage
      and tour_dtl_pk=p_tour_dtl_pk;
  exception when no_data_found then
    raise tour_not_found;
  end;

  begin
  select pax_status,
         birth_date,
        decode(birth_date,null,null,floor(months_between(l_tour_date, birth_date) / 12)) age,
         case when (floor(months_between(l_tour_date, birth_date) / 12)) <= get_param('CHILD_AGE_RESTRICTION') then 'C' else 'A' end,
         'Y'
    into l_status,
         l_birth_date,
         l_age,
         l_ticket_type,
         l_pax_ok
    from shex_pax_list
   where voyage=p_voyage
     and booking_no=p_booking_no;
  exception when no_data_found then
    raise pax_not_found;
  end;

  if l_pax_ok='Y' and l_tour_ok='Y' then
      case
          when l_age > child_age_restriction and
               l_status='Y' then
               l_sale_price:=l_curr_pax_adult_sp;  -- adult, active
          when l_age > child_age_restriction and
               l_status in ('E','C','A') then  -- adult, employee/concession/officer?
               l_sale_price:=l_curr_pax_adult_sp; ---nvl(l_emp_adult_sp, l_curr_pax_adult_sp); rnp 3/14/2025
          when l_age <= child_age_restriction and
               l_status='Y' then   -- child, active
               l_sale_price:=nvl(l_curr_pax_child_sp, l_curr_pax_adult_sp) ;
          when l_age <= child_age_restriction and
               l_status in ('E','C','A') then  -- child, employee/concession/officer?
               l_sale_price:=nvl(l_curr_pax_child_sp, l_curr_pax_adult_sp); --- rnp 3/14/2025 nvl(l_emp_child_sp, nvl(l_curr_pax_child_sp, l_curr_pax_adult_sp))  ;
          when l_age > child_age_restriction and
               p_booking_no is null then
               l_sale_price:=l_curr_pax_adult_sp;
          when l_age <= child_age_restriction and
               p_booking_no is null then
               l_sale_price:=nvl(l_curr_pax_child_sp, l_curr_pax_adult_sp);
          else
             l_sale_price:=l_curr_pax_adult_sp ;
      end case;

    return(l_sale_price);
  else
    return(0);
  end if;
exception
  when tour_not_found then
    raise_application_error(-20000,'Tour not found');

  when pax_not_found then
    raise_application_error(-20000,'Pax not found');

END SHEX_GET_TOUR_PRICE;

/
