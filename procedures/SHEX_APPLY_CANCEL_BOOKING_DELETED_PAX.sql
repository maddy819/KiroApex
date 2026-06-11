--------------------------------------------------------
--  DDL for Procedure SHEX_APPLY_CANCEL_BOOKING_DELETED_PAX
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "SBSAPEX"."SHEX_APPLY_CANCEL_BOOKING_DELETED_PAX" (p_voyage in  shex_tour_sales_hdr.voyage_no%type) as

BEGIN

  for i in (select h.sales_pk, d.amount, h.net_price, payer.deleted_date
                from SHEX_TOUR_SALES_DTL d,
                     shex_tour_sales_hdr h,
                     shex_pax_list                 payer
               where h.sales_pk = d.sales_pk
                 and h.bkng_status = 'B'
                 and payer.booking_no(+) = h.charged_to
               -- and (GET_POSTING_COMBINE_FLAG(d.sales_dtl_pk)) = 'P' --this will exclude the ones have $0 tickets
                 and h.voyage_no = payer.voyage
                 and payer.voyage = p_voyage --'Y220'
                --and pax_booking_no = '2Q2D4R02' --C102
                -- and tour_dtl_pk = 82948
                 and payer.deleted_date is not null and payer.pax_status = 'X'
                  and h.trn_source = 'P')
   loop

    shex_sales_pkg.apply_cancellation(i.sales_pk, 'Passenger deleted in Shipstar on ' ||  i.deleted_date, 'N', 'Passenger deleted');

    update shex_tour_sales_dtl
       set post_resp_code = '9998',
           post_resp_msg  = 'No Need to Post ' || to_char(sales_dtl_pk) ||  ' : Pax Deleted in Shipstar on ' || i.deleted_date
     where sales_pk = i.sales_pk;
  end loop;
   commit;
end SHEX_apply_cancel_booking_deleted_pax;

/
