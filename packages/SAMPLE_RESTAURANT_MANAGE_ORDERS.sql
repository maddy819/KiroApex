--------------------------------------------------------
--  DDL for Package SAMPLE_RESTAURANT_MANAGE_ORDERS
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."SAMPLE_RESTAURANT_MANAGE_ORDERS" 
as
  --------------------------------------------------------------
  -- constant name for collection
  c_items constant varchar2(30) := 'ITEMS';
  --------------------------------------------------------------
  -- create procedure for add a item temporarily
  procedure add_item (
    p_item_id  in number,
    p_quantity in number,
    p_utensils in varchar2,
    p_note     in varchar2 );
  --------------------------------------------------------------
  -- create procedure for remove a item temporarily
  procedure remove_item (
    p_item_id in number );
  --------------------------------------------------------------
  -- create function to get the number of items in the shopping cart
  function get_quantity
  return number;
  --------------------------------------------------------------
  -- create procedure for validate if a item exists in the shopping cart
  function get_utensils (
    p_item_id in number )
  return varchar2;
  --------------------------------------------------------------
  -- create procedure for validate if a item exists in the shopping cart
  function get_note (
    p_item_id in number )
  return varchar2;
  --------------------------------------------------------------
  -- create procedure for validate the item quantity in the shopping cart
  function item_quantity (
    p_item_id in number )
  return number;
  --------------------------------------------------------------
  -- create procedure for clear the cart
  procedure clear_cart;
  --------------------------------------------------------------
  -- create procedure to insert orders
  procedure create_order (
    p_order_id out sample_restaurant_orders.order_id%type,
    p_session_id in number );
end sample_restaurant_manage_orders;

/
