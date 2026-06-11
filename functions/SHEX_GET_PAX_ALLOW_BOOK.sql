--------------------------------------------------------
--  DDL for Function SHEX_GET_PAX_ALLOW_BOOK
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."SHEX_GET_PAX_ALLOW_BOOK" (p_voyage         in varchar2,
                                                   p_tour_dtl_pk    in number,
                                                   p_pax_booking_no in varchar2,
                                                   p_payer          in varchar2)  --- rnp 8/2/2016
  RETURN VARCHAR2 IS

  /*******************************************************************************
    Description : Return to Princess@Sea whether the passenger can book the tour or not
  *******************************************************************************/

  l_birth_date            shex_pax_list.birth_date%type;
  l_tour_date             shex_tourmstr_dtl.tour_date%type;
  l_payer_min_age         number;
  l_age                   number;
  l_age_conflict_as_Payer varchar2(10);
  l_age_conflict_for_tour varchar2(10);
  l_time_conflict         varchar2(10);
  l_has_avail_conflict    varchar2(10);
  l_pax_allow_booking     varchar2(10);
  l_tour_subcode          varchar2(100);
  l_pax_status            varchar2(1);
  tour_not_found           exception;
  pax_not_found            exception;
  age_conflict_not_found   exception;
  time_conflict_not_found  exception;
  avail_conflict_not_found exception;
  l_json varchar2(4000);

begin
  begin
    select tour_date, td.tour_subcode
      into l_tour_date, l_tour_subcode
      from shex_tourmstr_dtl td
     where td.tour_dtl_pk = p_tour_dtl_pk
       and td.voyage_no = p_voyage;

  exception
    when no_data_found then

     l_json := q'[
    {"Tour not found": "]' || l_tour_subcode || q'["
        }
        ]';
    htp.p(l_json);
     -- raise tour_not_found;
  end;

  begin

    select l.birth_date, l.pax_status
      into l_birth_date, l_pax_status
      from shex_pax_list l
     where l.booking_no = p_pax_booking_no
       and l.voyage = p_voyage;
  exception
    when no_data_found then
      raise pax_not_found;
  end;

  select floor(months_between(l_tour_date, l_birth_date) / 12)
    into l_age
    from dual;

  l_payer_min_age := to_number(get_param('PAYER_MIN_AGE'));

  /*Has age conflict as a payer or not*/
  IF l_age < l_payer_min_age then
    l_age_conflict_as_Payer := 'Y';
  else
    l_age_conflict_as_Payer := 'N';

  END IF;

  Begin
    /*Has age conflict for the tour or not*/
    select nvl(shex_util_pkg.has_age_conflict(p_tour_dtl_pk,
                                              p_pax_booking_no),
               'N')
      into l_age_conflict_for_tour
      from dual;
  exception
    when no_data_found then
      raise age_conflict_not_found;
  end;

  begin
    /*Has time conflict with the tour or not*/
    select nvl(shex_waitlist_pkg.has_time_conflict(p_tour_dtl_pk,
                                                   p_pax_booking_no),
               'N')
      into l_time_conflict
      from dual;
  exception
    when no_data_found then
      raise time_conflict_not_found;
  end;

  begin
    /*Is there enough space to book or not*/
    select case
             when nvl(shex_util_pkg.get_mobile_tour_avail(p_tour_dtl_pk), 0) <= 0 then
              'Y'
             else
              'N'
           End has_avail_conflict
      into l_has_avail_conflict
      from dual;
  exception
    when no_data_found then
      raise avail_conflict_not_found;
  end;

/* rnp 8/2/2016 criteria to determine the value of pax_allow_booking_flag
   1 l_age_conflict_as_Payer   - payer only
   2 l_age_conflict_for_tour   - payer and participant
   3 l_time_conflict           - payer and participant
   4 l_has_avail_conflict      - payer and participant
   5 l_pax_status              - payer and participant
*/
  if p_payer = 'Y' then  --- rnp 8/2/2016 use different set of criteria for payer
   IF (l_age_conflict_as_Payer = 'N' and
       l_age_conflict_for_tour = 'N' and
       l_time_conflict = 'N' and
       l_has_avail_conflict = 'N' and
       l_pax_status != 'X'
      ) THEN
    l_pax_allow_booking := 'Y';
   ELSE
    l_pax_allow_booking := 'N';
   END IF;

  else --- p_payer = 'N'  --- rnp 8/2/2016 use different set of criteria for participant

   IF (l_age_conflict_for_tour = 'N' and
       l_time_conflict = 'N' and
       l_has_avail_conflict = 'N' and
       l_pax_status != 'X'
      ) THEN
    l_pax_allow_booking := 'Y';
   ELSE
    l_pax_allow_booking := 'N';
   END IF;

  end if;

  return l_pax_allow_booking;

exception
  when tour_not_found then

   raise_application_error(-20000, 'tour not found');
  /*  l_json := q'[
    {"Tour not found": "]' || l_tour_subcode || q'["
        }
        ]';
    htp.p(l_json);*/

  when pax_not_found then
    raise_application_error(-20000, 'passenger not found');

  when age_conflict_not_found then
    raise_application_error(-20000, 'age conflict not found');

  when time_conflict_not_found then
    raise_application_error(-20000, 'time conflict not found');

  when avail_conflict_not_found then
    raise_application_error(-20000, 'availability conflict not found');
END SHEX_GET_PAX_ALLOW_BOOK;

/
