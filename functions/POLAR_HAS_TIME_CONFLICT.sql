--------------------------------------------------------
--  DDL for Function POLAR_HAS_TIME_CONFLICT
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."POLAR_HAS_TIME_CONFLICT" (p_tour_dtl_pk in number,
                                                    p_booking_no in varchar2)
  return varchar2 AS
    l_depart date;
    l_return date;
    l_all_day_yn     shex_tourmstr_hdr.all_day_yn%type;
    l_tour_conflict  varchar2(1000);
    l_same_tour      varchar2(1000);
    l_count_conflict number;
    l_count_same_tour number;

  BEGIN
    -- get new tour depart_date and return_date for future comparison
    select tmd.depart_date,
           tmd.return_date,
           tmh.all_day_yn
      into l_depart,
           l_return,
           l_all_day_yn
      from shex_tourmstr_dtl tmd,
           shex_tourmstr_hdr tmh
     where tmd.tour_dtl_pk = p_tour_dtl_pk
       and tmh.tour_hdr_pk = tmd.tour_hdr_pk;

    if l_depart is null or l_return is null or l_all_day_yn = 'Y' or p_booking_no in ('$SE-1','$TEMP-1') then
      -- no time conflict if depart or return is null or it is an all day tour or special accounts
      return null;
    else
      -- count of the same purchased ticket (to resolve double booking in Polar)
      select tour_subcode, count(*)
        into l_same_tour, l_count_same_tour
        from shex_tour_with_sales_v tsh
       where tsh.pax_booking_no = p_booking_no
         and tsh.tour_dtl_pk=p_tour_dtl_pk
         and tsh.bkng_status = 'B'
         group by tour_subcode;

      if nvl(l_count_same_tour,0) <= 1 then --- no double booking
        l_same_tour:=null;
      end if;

      -- compare new tour dates against already purchased tours for the passenger
      select count(*)
        into l_count_conflict --- check against tour already purchased
        from (select tour_subcode, depart_date  depart_time,
                     return_date  return_time
                from shex_tour_sales_hdr tsh,
                     shex_tourmstr_dtl tmd,
                      shex_tourmstr_hdr tmh
               where tmd.tour_dtl_pk = tsh.tour_dtl_pk
                 and tmh.tour_hdr_pk = tmd.tour_hdr_pk
                 and nvl(tmh.all_day_yn,'N') = 'N'      -- not all day tour
                 and tsh.pax_booking_no = p_booking_no  -- participant booking no
                 and tmd.tour_dtl_pk != p_tour_dtl_pk   -- except for the tour being compared with
                 and tsh.bkng_status = 'B'              -- booked only
             )
       where l_depart between depart_time and return_time
          or l_return between depart_time and return_time
          or depart_time between l_depart and l_return
          or return_time between l_depart and l_return;

       if nvl(l_count_conflict,0) = 0 then  -- no tour conflict
          l_tour_conflict:=null;

       elsif l_count_conflict = 1 then  -- found 1 tour conflict
         select tour_subcode into l_tour_conflict
           from (select tour_subcode, depart_date  depart_time,
                        return_date  return_time
                   from shex_tour_sales_hdr tsh,
                        shex_tourmstr_dtl tmd,
                        shex_tourmstr_hdr tmh
                  where tmd.tour_dtl_pk = tsh.tour_dtl_pk
                    and tmh.tour_hdr_pk = tmd.tour_hdr_pk
                    and nvl(tmh.all_day_yn,'N') = 'N'
                    and tsh.pax_booking_no = p_booking_no
                    and tmd.tour_dtl_pk!=p_tour_dtl_pk
                    and tsh.bkng_status = 'B'
                 )
         where l_depart between depart_time and return_time
            or l_return between depart_time and return_time
            or depart_time between l_depart and l_return
            or return_time between l_depart and l_return;
      /* else  -- found more than 1 tour conflict
         begin
            for i in (select tour_subcode into l_tour_conflict
                        from (select tour_subcode, depart_date  depart_time,
                                     return_date  return_time
                                from shex_tour_sales_hdr tsh,
                                     shex_tourmstr_dtl tmd,
                                     shex_tourmstr_hdr tmh
                               where tmd.tour_dtl_pk = tsh.tour_dtl_pk
                                 and tmh.tour_hdr_pk = tmd.tour_hdr_pk
                                 and nvl(tmh.all_day_yn,'N') = 'N'
                                 and tsh.pax_booking_no = p_booking_no
                                 and tmd.tour_dtl_pk!=p_tour_dtl_pk
                                 and tsh.bkng_status = 'B'
                              )
                       where l_depart between depart_time and return_time
                          or l_return between depart_time and return_time
                          or depart_time between l_depart and l_return
                          or return_time between l_depart and l_return) loop
              l_tour_conflict := l_tour_conflict ||' '||i.tour_subcode;
             end loop;
         end;*/
       end if;
    end if;

    return l_tour_conflict||' '||l_same_tour;

  END polar_has_time_conflict;

/
