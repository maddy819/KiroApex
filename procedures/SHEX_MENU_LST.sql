--------------------------------------------------------
--  DDL for Procedure SHEX_MENU_LST
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "SBSAPEX"."SHEX_MENU_LST" is

  l_app_id number := 105;
  l_menu_id number;
  l_menu_id_2 number;
  l_menu_id_3 number;

BEGIN

  for i in (select menu_id from shex_menu where app_id = l_app_id) loop
    delete from shex_menu_groups where menu_id = i.menu_id;
    delete from shex_menu_pages where menu_id = i.menu_id;
    delete from shex_menu where menu_id = i.menu_id;
  end loop;
--------------------------------------------------------------------------------
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (null, 'Home', 1, 10, 1, l_app_id) returning menu_id into l_menu_id;
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Corp User');

/*01292015 this home page is only for read only users*/
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (null, 'Home', 112, 12, 1, l_app_id) returning menu_id into l_menu_id;
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Read Only');

  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (null, 'Charts', 121, 15, 1, l_app_id) returning menu_id into l_menu_id;
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Corp User');

--------------------------------------------------------------------------------
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (null, 'Tour Maintenance', null, 18, 1, l_app_id) returning menu_id into l_menu_id;
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Corp User');

  --07202022 LC
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Cancel Deleted Pax Bookings', 23, 19, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 23);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');

  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Regular Tour', 2, 21, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 2);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');

  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Transfer/Shuttle', 14, 22, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 14);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');

  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Ticket Verbiage', 95, 23, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 95);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Corp User');

  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Reservations', 111, 24, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 111);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');--03/27
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');

  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Attendance', 51, 25, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 51);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');

  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Self Booking Control', 18, 26, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 18);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');


  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Special Procedures', 106, 27, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 106);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');

  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Move To A New Tour', 107, 28, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 107);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User'); --03/27
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');
--------------------------------------------------------------------------------
--  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (null, 'Pricing', 65, 30, 1, l_app_id) returning menu_id into l_menu_id;
--------------------------------------------------------------------------------
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (null, 'Booking', null, 30, 1, l_app_id) returning menu_id into l_menu_id;
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX User');

  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Book a Tour', 30, 40, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 30);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');

  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Mass Refund', 132, 51, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 132);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');

  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id,  'Batch Print', 74, 52, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 74);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');

--------------------------------------------------------------------------------
/*  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (null, 'Discount', null, 40, 1, l_app_id) returning menu_id into l_menu_id;
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Deals', 5, 41, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id, 5);
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Volume Discount', 4, 42, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id, 4);
*/
--------------------------------------------------------------------------------

  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (null, 'Reports', null, 58, 1, l_app_id) returning menu_id into l_menu_id;
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Corp User');

  /*90K account*/
    -- 05/21/2021 lc
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, '90K Account List', 20, 59, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 20);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
 /*Passenger List*/
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'All Passengers', 109, 60, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 109);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
 /* insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');*/
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');

--BPG Claims
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'BPG Report', 4, 61, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 4);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');

-- 02/07/2022 lc
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Cabin Section', 21, 62, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 21);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');


/*
--Cancelled/Refunded Tours  4/22/2016 moved under Sales menu
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Cancelled/Refunded Tours', 5, 62, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 5);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');
*/
  --Dispatch Manager
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Dispatch Manager', 117, 63, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 117);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');

  /*Duplicate Tickets*/
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Duplicate Tickets', 93, 64, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 93);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
 /* insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');*/
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');

 /*DW reports*/
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'DW Reports', 91, 65, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 91);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');
  /*insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
    insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
  */

  -- 05/21/2021 lc
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Elite 10% Off Exclude Tours', 26, 66, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 26);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');


  -- 01/14/2014 rnp
  -- 03/24/2015 htf, disable until we get the source correct
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Folio Discrepancy', 133, 67, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 133);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');
-- insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
-- insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');



 /*Mail Merge*/
  select m.menu_id  into l_menu_id  from shex_menu m where m.description = 'Reports';
  --07282015 RP group all mail merge
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Mail Merge Download', null, 70, 1, l_app_id) returning menu_id into l_menu_id;
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Corp User');

 --12202015 LC
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Debarking Port Promo', 249, 71, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 249);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');

  --07232015 LC
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Discovery Dollar', 800, 72, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 800);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');

  --04142015 LC
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Pax by Cabin by Tour', 138, 73, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 138);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');

  --07232015 LC
/*  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Promo Target', 148, 122, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 148);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');*/

  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Promo Target', 248, 74, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 248);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');

  select m.menu_id  into l_menu_id  from shex_menu m where m.description = 'Reports';
  --07232015 LC
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Passengers with Promotion', 149, 90, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 149);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');

  --posting details
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Posting Details', 108, 91, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 108);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
 /* insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');*/
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');

    --09012015 LC
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Print Payer Summary', 19, 92, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 19);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');

/*--Rebate removed rnp 10/14/2021
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Rebate Report', 24, 93, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 24);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');*/

  /*rollsheet*/
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Rollsheet', 176, 94, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 176);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');

 /*Sales*/
  select m.menu_id  into l_menu_id  from shex_menu m where m.description = 'Reports';
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Sales', null, 115, 1, l_app_id) returning menu_id into l_menu_id;
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Corp User');

  --- rnp 4/8/2016
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Cancelled/Refunded Tours', 5, 116, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 5);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');

  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Sales Journal', 8, 117, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 8);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');
 /* insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');

  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Sales Transactions', 81, 116, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 81);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');

  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');*/

  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Sales Summary - By Tour', 27, 118, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 27);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');

  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Sales Summary - On Board', 39, 119, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 39);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');

--07052022 lc
    insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Sales by Staff', 83, 120, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 83);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');

  --LC 08/07/2015
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Transactions By Day', 181, 121, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 181);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');

  select m.menu_id  into l_menu_id  from shex_menu m where m.description = 'Reports';
 /*Tours*/
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Tours', null,122, 1, l_app_id) returning menu_id into l_menu_id;
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id, 'ShoreX Corp User');



  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Tour Dispatch', 7, 122, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 7);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');

  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Tour List', 82, 123, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 82);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');

  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Tour Pax Nationality', 139, 124, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 139);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');




  select m.menu_id  into l_menu_id  from shex_menu m where m.description = 'Reports';
  /* vendor email report */
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Vendor eMail', 130, 150, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 130);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');
  /*  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');*/

  /*Vendor Invoices*/
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Vendor Invoices', 105, 151, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 105);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');
 /* insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
    insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
 */

  /*Waitlist*/
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Waitlist', 113, 152, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 113);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');

  --TPC Claims  rnp 4/30/2020
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'TPC Report', 25, 140, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 25);  --- rnp 8/11/2021 corrected from 5 to 25
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');
/*
  ---
  insert into shex_menu (parent_menu_id, description, page, sequence, ind_active, app_id) values (l_menu_id, 'Double Booking', 6, 153, 1, l_app_id) returning menu_id into l_menu_id_2;
  insert into shex_menu_pages (menu_id, page) values (l_menu_id_2, 6);
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Super Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Admin');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX User');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Read Only');
  insert into shex_menu_groups (menu_id, group_name) values (l_menu_id_2, 'ShoreX Corp User');
*/
  commit;

END shex_menu_lst;

/
