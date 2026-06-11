--------------------------------------------------------
--  DDL for Procedure SHEX_EMERGENCY_MANIFEST
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "SBSAPEX"."SHEX_EMERGENCY_MANIFEST" 
as 
  l_voyage_no shex_voyage.voyage_no%type;
  l_ship_code shex_voyage.ship_code%type;
begin 
  --start: get voyage number 
  begin 
    select 
        sv.voyage_no
      , sv.ship_code  
    into 
        l_voyage_no
      , l_ship_code
    from shex_voyage sv
    where 1 = 1
    and sv.eoc_status = 'ACTIVE'
    and sv.current_voyage = 'true';
  exception 
    when others then 
      l_voyage_no := null;  
  end;
  --end: get voyage number 

  --start: merge process for crew
  merge into shex_emergency_manifest_crew scem
    using (
      select 
          a.first_name
        , a.last_name
        , a.birth_date
        , a.nationality  
        , a.gender
        , a.passport_no
        , a.passport_expiry_date
        , a.passport_country
        -- , we.cell_phone
        -- , we.home_phone
        -- , we.email
        -- , we.onboard
        -- , we.res_country
        -- , we.gateway_city
        -- , we.emc_name
        -- , we.emc_relation
        -- , we.emc_day_phone
        -- , we.emc_eve_phone
        , a.booking_no
      from account@shipstar a
      -- left join w_emergency we on a.passport_no = we.passport_no
      where 1 = 1
      and voyage_no = l_voyage_no
      and cat = 'S'
      and pax_status = 'Y'
    ) a
    on (scem.booking_no = a.booking_no)
    when matched then
      update set
          first_name = a.first_name
        , last_name = a.last_name
        , dob = a.birth_date
        , country = a.nationality
        , gender = a.gender
        , passport_number = a.passport_no
        , passport_expiration_date = a.passport_expiry_date
        , passport_country = a.passport_country
        , ship_code = l_ship_code
        , voyage_number = l_voyage_no
        , modified_on = sysdate
        -- , cel_phone = a.cell_phone
        -- , home_phone = a.home_phone
        -- , personal_email = a.email
        -- , gateway_city = a.gateway_city
        -- , onboard = a.onboard
        , unique_id_number = a.booking_no
        -- , emergency_contact_first_name = a.emc_name
        -- , emergency_contact_relationship = a.emc_relation
        -- , emergency_contact_work_phone = a.emc_day_phone
        -- , emergency_contact_home_phone = a.emc_eve_phone
    when not matched then
      insert (
          first_name
        , last_name
        , dob
        , country
        , gender
        , passport_number
        , passport_expiration_date
        , passport_country
        , ship_code
        , voyage_number
        , booking_no
        -- , cel_phone
        -- , home_phone
        -- , personal_email
        -- , gateway_city
        -- , onboard
        , unique_id_number
        -- , emergency_contact_first_name
        -- , emergency_contact_relationship
        -- , emergency_contact_work_phone
        -- , emergency_contact_home_phone
      ) values (
          a.first_name
        , a.last_name
        , a.birth_date
        , a.nationality
        , a.gender
        , a.passport_no
        , a.passport_expiry_date
        , a.passport_country
        , l_ship_code
        , l_voyage_no
        , a.booking_no
        -- , a.cell_phone
        -- , a.home_phone
        -- , a.email
        -- , a.gateway_city
        -- , a.onboard
        , a.booking_no
        -- , a.emc_name
        -- , a.emc_relation
        -- , a.emc_day_phone
        -- , a.emc_eve_phone
      );
  commit;
  --end: merge process for crew  

  --start: delete non existing records
  delete 
  from shex_emergency_manifest_crew semc
  where 1 = 1
  and voyage_number = l_voyage_no
  and not exists (
    select 1
    from account@shipstar a
    where 1 = 1
    and a.voyage_no = l_voyage_no
    and a.cat = 'S'
    and a.pax_status = 'Y'
    and a.booking_no = semc.booking_no
  );
  --end: delete non existing records

   --start: delete non-active voyage information
   delete 
   from shex_emergency_manifest_crew semc
   where 1 = 1
   and voyage_number <> l_voyage_no;
   commit;
   --end: delete non-active voyage information

  --start: merge process for pax
  merge into shex_emergency_manifest_pax scem
    using (
      with w_emergency
      as (
        select 
            p.first_name
          , pp.middle_name
          , p.last_name
          , pp.home_mobile cell_phone
          , pp.home_phone
          , pp.home_email email
          , p.birth_date dob
          , pp.res_country
          , p.ero_air_city gateway_city
          , p.gender
          , p.passport_no
          , p.passport_expiry_date
          , decode (p.pax_status,'X', 'N', 'Y') onboard
          , p.booking_no unique_id_#
          , p.cabin --stateroom #
          , p.passport_country
          , pp.emc_name --emergency contact first name ??
          , pp.emc_relation --emergency contact relationship
          , pp.emc_day_phone --W.emergency contact cell phone
          , pp.emc_eve_phone --emergency contact home phone
          , pp.booking_no 
          , pp.pif_twid 
        from 
            pax@shipstar p
          , pax_pif@shipstar pp 
        where p.booking_no = pp.booking_no
        and p.voyage_no = pp.voyage_no
        and p.voyage_no = l_voyage_no
        and p.pax_status != 'X'
        and p.cabin not like '$%'
      )
      select 
          a.first_name
        , a.last_name
        , a.birth_date
        , a.nationality  
        , a.gender
        , a.passport_no
        , a.passport_expiry_date
        , a.passport_country
        , we.cell_phone
        , we.home_phone
        , we.email
        , we.onboard
        , we.res_country
        , we.gateway_city
        , we.emc_name
        , we.emc_relation
        , we.emc_day_phone
        , we.emc_eve_phone
        , a.booking_no
        , we.middle_name
        , we.pif_twid 
        , we.cabin
      from account@shipstar a
      left join w_emergency we on a.booking_no = we.booking_no
      where 1 = 1
      and voyage_no = l_voyage_no
      and cat = 'P'
    ) a
    on (scem.booking_no = a.booking_no)
    when matched then
      update set
          first_name = a.first_name
        , last_name = a.last_name
        , dob = a.birth_date
        , country = a.nationality
        , gender = a.gender
        , passport_number = a.passport_no
        , passport_expiration_date = a.passport_expiry_date
        , passport_country = a.passport_country
        , ship_code = l_ship_code
        , voyage_number = l_voyage_no
        , modified_on = sysdate
        , cel_phone = a.cell_phone
        , home_phone = a.home_phone
        , personal_email = a.email
        , gateway_city = a.gateway_city
        , onboard = a.onboard
        , unique_id_number = a.booking_no
        , emergency_contact_first_name = a.emc_name
        , emergency_contact_relationship = a.emc_relation
        , emergency_contact_work_phone = a.emc_day_phone
        , emergency_contact_home_phone = a.emc_eve_phone
        , middle_name = a.middle_name
        , twid = a.pif_twid 
        , state_room_number = a.cabin
    when not matched then
      insert (
          first_name
        , last_name
        , dob
        , country
        , gender
        , passport_number
        , passport_expiration_date
        , passport_country
        , ship_code
        , voyage_number
        , booking_no
        , cel_phone
        , home_phone
        , personal_email
        , gateway_city
        , onboard
        , unique_id_number
        , emergency_contact_first_name
        , emergency_contact_relationship
        , emergency_contact_work_phone
        , emergency_contact_home_phone
        , middle_name
        , twid 
        , state_room_number
      ) values (
          a.first_name
        , a.last_name
        , a.birth_date
        , a.nationality
        , a.gender
        , a.passport_no
        , a.passport_expiry_date
        , a.passport_country
        , l_ship_code
        , l_voyage_no
        , a.booking_no
        , a.cell_phone
        , a.home_phone
        , a.email
        , a.gateway_city
        , a.onboard
        , a.booking_no
        , a.emc_name
        , a.emc_relation
        , a.emc_day_phone
        , a.emc_eve_phone
        , a.middle_name
        , a.pif_twid 
        , a.cabin
      );
  commit;
  --end: merge process for pax
  --start: delete non existing records
  delete 
  from shex_emergency_manifest_pax semc
  where 1 = 1
  and voyage_number = l_voyage_no
  and not exists (
    select 1
    from 
        pax@shipstar p
      , pax_pif@shipstar pp 
    where 1 = 1
    and p.booking_no = pp.booking_no
    and p.booking_no = semc.booking_no
    and p.voyage_no = pp.voyage_no
    and p.voyage_no = l_voyage_no
    and p.pax_status != 'X'
    and p.cabin not like '$%'
  );
  commit;
  --end: delete non existing records

  --start: delete non-active voyage information
  delete 
  from shex_emergency_manifest_pax semc
  where 1 = 1
  and voyage_number <> l_voyage_no;
  commit;
  --end: delete non-active voyage information

end shex_emergency_manifest;

/
