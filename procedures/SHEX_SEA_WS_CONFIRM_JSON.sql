--------------------------------------------------------
--  DDL for Procedure SHEX_SEA_WS_CONFIRM_JSON
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "SBSAPEX"."SHEX_SEA_WS_CONFIRM_JSON" ( p_json in BLOB
                                               /*l_tour_dtl_pk     in shex_tourmstr_dtl.tour_dtl_pk%type,
                                                l_voyage_no            in shex_voyage.voyage_no%type,
                                                l_charged_to           in shex_pax_list.booking_no%type,
                                                l_pax1_booking_no      in shex_pax_list.booking_no%type,
                                                l_pax2_booking_no      in shex_pax_list.booking_no%type,
                                                l_pax3_booking_no      in shex_pax_list.booking_no%type,
                                                l_pax4_booking_no      in shex_pax_list.booking_no%type,
                                                l_booking_ticket_count in number,
                                                l_device               in varchar2 default null*/) 
as
  /* start: old parameters - 11/07/2024 pc28624 */
  l_tour_dtl_pk             shex_tourmstr_dtl.tour_dtl_pk%type;
  l_voyage_no               shex_voyage.voyage_no%type;
  l_charged_to              shex_pax_list.booking_no%type;
  l_pax1_booking_no         shex_pax_list.booking_no%type;
  l_pax2_booking_no         shex_pax_list.booking_no%type;
  l_pax3_booking_no         shex_pax_list.booking_no%type;
  l_pax4_booking_no         shex_pax_list.booking_no%type;
  l_booking_ticket_count    number;
  l_device                  varchar2(4000);
  /* end: old parameters */
  l_json      varchar2(4000);
  json_output varchar2(4000);
  /*  l_mobil_avail_ticket number := 0;*/
  l_tour_subcode shex_tourmstr_dtl.tour_subcode%type;

  l_pax_status  shex_tour_sales_hdr.pax_status%type;
  l_pax_type    shex_tour_sales_hdr.pax_type%type;
  l_ticket_type shex_tour_sales_hdr.ticket_type%type;
  l_sale_price  shex_tour_sales_hdr.sale_price%type;

  l_language          shex_tour_sales_hdr.language%type;
  l_tour_date         shex_tourmstr_dtl.tour_date%type;
  l_batch_no          shex_booking_queue.batch_no%type; --- auto generated batch number
  l_confirmation_code shex_booking_queue.confirmation_code%type;
  l_processed_count   number := 0;
  /*l_unsuccess_count   number := 0;*/
  l_batch_status_code shex_booking_queue.batch_status_code%type := 'New';
  l_batch_msg         shex_booking_queue.batch_msg%type := 'New Reservation';

  l_soldout           shex_booking_queue.batch_status_code%type default '1010';
  l_soldoutMsg        shex_booking_queue.batch_msg%type default 'Sold Out';
  l_timeConf          shex_booking_queue.batch_status_code%type default '1012'; --061118 LC
  l_timeConfMsg       shex_booking_queue.batch_msg%type default 'Time Conflict'; --061118 LC
  l_dupReservation    shex_booking_queue.batch_status_code%type default '1011'; --061118 LC
  l_dupReservationMsg shex_booking_queue.batch_msg%type default 'Duplicate Reservation in Queue'; --061118 LC
  l_unknownError      shex_booking_queue.batch_status_code%type default '1030'; --061118 LC
  l_unknownErrorMsg   shex_booking_queue.batch_msg%type default 'UNKNOWN ERROR'; --061118 LC

  l_priority                  shex_booking_queue.priority%type := 10;
  l_batch_time_conflict       number := 0; --if there are any tour time conflict with the batch passengers
  l_dup_in_queue              varchar2(1) := 'N'; -- 061218 LC: duplicate bookings insert into q table
  l_counter_loop              number := 0;
  l_diff                      number := 0; --060618 LC: time different since the record was created
  l_PROCESS_QUEUE_TIME_IN_SEC number := 0; --06112018: LC: PROCESS_QUEUE_TIME_IN_SECOND from param table
  l_vc_arr2                   APEX_APPLICATION_GLOBAL.VC_ARR2; --new 061218
  l_pax_string                varchar2(35); --new 061218 --changed to 35 to avoid error if there are 4 bookings SC
  l_line                      number; --01102024 SC: to identify line with error
  v_batch_no                  shex_booking_confirmed.batch_no%type;
  v_voyage_no                 shex_booking_confirmed.voyage_no%type;
  v_tour_dtl_pk               shex_booking_confirmed.tour_dtl_pk%type;
  v_tour_subcode              shex_booking_confirmed.tour_subcode%type;
  v_ticket_count              shex_booking_confirmed.ticket_count%type;
  v_batch_status_code         shex_booking_confirmed.batch_status_code%type;
  v_batch_msg                 shex_booking_confirmed.batch_msg%type;
  v_batch_sale_total          shex_booking_confirmed.batch_sale_total%type;
  v_confirmation_code         shex_booking_confirmed.confirmation_code%type;
  v_apex_session_id           shex_booking_confirmed.apex_session_id%type;
  v_charged_to                shex_booking_confirmed.charged_to%type;
  v_pax1_booking_no           shex_booking_confirmed.pax1_booking_no%type;
  v_pax1_status               shex_booking_confirmed.pax1_status%type;
  v_pax1_type                 shex_booking_confirmed.pax1_type%type;
  v_pax1_ticket_type          shex_booking_confirmed.pax1_ticket_type%type;
  v_pax1_sale_price           shex_booking_confirmed.pax1_sale_price%type;
  v_pax2_booking_no           shex_booking_confirmed.pax2_booking_no%type;
  v_pax2_status               shex_booking_confirmed.pax2_status%type;
  v_pax2_type                 shex_booking_confirmed.pax2_type%type;
  v_pax2_ticket_type          shex_booking_confirmed.pax2_ticket_type%type;
  v_pax2_sale_price           shex_booking_confirmed.pax2_sale_price%type;
  v_pax3_booking_no           shex_booking_confirmed.pax3_booking_no%type;
  v_pax3_status               shex_booking_confirmed.pax3_status%type;
  v_pax3_type                 shex_booking_confirmed.pax3_type%type;
  v_pax3_ticket_type          shex_booking_confirmed.pax3_ticket_type%type;
  v_pax3_sale_price           shex_booking_confirmed.pax3_sale_price%type;
  v_pax4_booking_no           shex_booking_confirmed.pax4_booking_no%type;
  v_pax4_status               shex_booking_confirmed.pax4_status%type;
  v_pax4_type                 shex_booking_confirmed.pax4_type%type;
  v_pax4_ticket_type          shex_booking_confirmed.pax4_ticket_type%type;
  v_pax4_sale_price           shex_booking_confirmed.pax4_sale_price%type;
  --- rnp 7/15/2016
  v_pax1_pax_name shex_booking_confirmed.pax1_pax_name%type;
  v_pax2_pax_name shex_booking_confirmed.pax2_pax_name%type;
  v_pax3_pax_name shex_booking_confirmed.pax3_pax_name%type;
  v_pax4_pax_name shex_booking_confirmed.pax4_pax_name%type;
  /* To manage blob */
  l_clob         CLOB;
  l_dest_offset  PLS_INTEGER := 1;
  l_src_offset   PLS_INTEGER := 1;
  l_lang_context PLS_INTEGER := DBMS_LOB.default_lang_ctx;
  l_warning      PLS_INTEGER;

begin
  -- Convert the BLOB to a CLOB.
  DBMS_LOB.createtemporary(
    lob_loc => l_clob,
    cache   => FALSE,
    dur     => DBMS_LOB.call);

  DBMS_LOB.converttoclob(
   dest_lob      => l_clob,
   src_blob      => p_json,
   amount        => DBMS_LOB.lobmaxsize,
   dest_offset   => l_dest_offset,
   src_offset    => l_src_offset, 
   blob_csid     => DBMS_LOB.default_csid,
   lang_context  => l_lang_context,
   warning       => l_warning);

  /* start: Parse JSON - 11/07/2024: pc28624 */
  APEX_JSON.parse(l_clob);
  l_tour_dtl_pk := APEX_JSON.get_number(p_path => 'tour_dtl_pk');
  l_voyage_no := APEX_JSON.get_varchar2(p_path => 'voyage_no');
  l_charged_to := APEX_JSON.get_varchar2(p_path => 'charged_to');
  l_pax1_booking_no := APEX_JSON.get_varchar2(p_path => 'pax1_booking_no');
  l_pax2_booking_no := APEX_JSON.get_varchar2(p_path => 'pax2_booking_no');
  l_pax3_booking_no := APEX_JSON.get_varchar2(p_path => 'pax3_booking_no');
  l_pax4_booking_no := APEX_JSON.get_varchar2(p_path => 'pax4_booking_no');
  l_booking_ticket_count := APEX_JSON.get_number(p_path => 'booking_ticket_count');
  l_device := APEX_JSON.get_varchar2(p_path => 'device');
  /* end: Parse JSON */
  /*l_mobil_avail_ticket := shex_util_pkg.get_mobile_tour_avail(l_tour_dtl_pk);*/
  --get tour information for the booking batch
  l_line := 10100;
  select tour_date, tour_subcode
    into l_tour_date, l_tour_subcode
    from shex_tourmstr_dtl
   where voyage_no = l_voyage_no
     and tour_dtl_pk = l_tour_dtl_pk;

  /*061218 LC: Checking if there are any exiting tour time conflict with the batch passengers. Return 1 or 0
  If there is one conflict found, skip insert into the Q table and return json 1012 Time Conflict error*/

  l_line := 10120;
  select shex_process_queue_pkg.QUEUE_BATCH_CONFLICT_CHECK(l_tour_dtl_pk,
                                                           l_VOYAGE_NO,
                                                           l_PAX1_BOOKING_NO,
                                                           l_PAX2_BOOKING_NO,
                                                           l_PAX3_BOOKING_NO,
                                                           l_PAX4_BOOKING_NO)
    into l_batch_time_conflict
    from dual;

  /*061218 LC: check if there are any duplicate entry in the q table: return Y or N*/
  l_line := 10130;
  select shex_mobile_pkg.has_duplicate_in_queue(l_VOYAGE_NO,
                                                l_tour_dtl_pk,
                                                l_PAX1_BOOKING_NO)
    into l_dup_in_queue
    from dual;

  IF (l_batch_time_conflict = 0 and l_dup_in_queue = 'N') THEN
    -- 061218   LC only when there are no time conlfic in the entire batch passengers nor duplicate in Q , then insert into Q, else, just return error json
    l_line := 10140;
    l_batch_no := shex_queue_batchno_seq.nextval; --- assign an auto generated batch number
    -- 061218 LC: new for loop

    l_line := 10150;
    l_pax_string := (l_PAX1_BOOKING_NO || ':' || l_PAX2_BOOKING_NO || ':' ||
                    l_PAX3_BOOKING_NO || ':' || l_PAX4_BOOKING_NO);
    l_line := 10160;
    l_vc_arr2    := apex_util.string_to_table(l_pax_string);

    for i in 1 .. l_vc_arr2.count loop
      IF l_vc_arr2(i) != '0' then
       l_line := 10170 + i;
        select p.status,
               p.pax_type,
               p.language_code,
               case
                 when (floor(months_between(l_tour_date, birth_date) / 12)) <=
                     --- rnp 07/28/2016 must be converted into number because the value came from shex_param.param_value which is defined as varchar2
                      to_number(get_param('CHILD_AGE_RESTRICTION')) then
                  'C'
                 else
                  'A'
               end
          into l_pax_status, l_pax_type, l_language, l_ticket_type
          from shex_all_pax_v p
         where p.booking_no = l_vc_arr2(i)
           and p.voyage = l_VOYAGE_NO;

        --Get tour price
        l_line := 10180 + i;
        select SHEX_GET_TOUR_PRICE(l_voyage_no, l_tour_dtl_pk, l_vc_arr2(i))
          into l_sale_price
          from dual;
        --insert first pax into the shex_booking_queue table
        l_line := 10190 + i;
        shex_mobile_pkg.put_into_queue(l_voyage_no, --- voyage_no
                                       l_tour_dtl_pk, --- shex_tourmstr_dtl.tour_dtl_pk
                                       l_tour_subcode, --- shex_tourmstr_dtl.tour_subcode
                                       l_booking_ticket_count, --- total number of ticket purchased
                                       l_vc_arr2(i), --- participant booking no
                                       l_CHARGED_TO, --- payer booking no
                                       l_pax_status, --- participant status
                                       l_pax_type, --- participant type (Pax,Officer,SpclAccnt)
                                       l_ticket_type, --- participant type (Adult, Child)
                                       l_sale_price, --- tour sale price
                                       l_batch_no, --- auto generated number (shex_queue_batchno_seq
                                       l_batch_status_code, --- batch_status_code:upon insert value is always N (New Reservation)
                                       l_batch_msg, --- batch_msg:upon insert value is always New Reservation
                                       'PrincessAtSea', --- upon insert value is always 'Mobile'
                                       l_priority,
                                       l_confirmation_code,
                                       l_device);

      end if;
    end loop;

    commit;

    --Use updated_date to decide how many tickets have been processed in the batch
    l_line := 10200;
    select count(*)
      into l_processed_count
      from shex_booking_queue q
     where q.batch_no = l_batch_no
          /*and q.batch_status_code in (select c.return_code from shex_post_return_code c where c.post_flag ='S')*/
       and q.updated_date is not null;

    -- processed count should be the same as # of booking tickets when the batch is finished processing
    while l_processed_count != l_booking_ticket_count loop
      dbms_lock.sleep(.5);
      begin
        l_line := 10210;
        select count(*)
          into l_processed_count
          from shex_booking_queue q
         where q.batch_no = l_batch_no
           and q.updated_date is not null;

        l_line := 10220;
        select to_char((sysdate - b.created_date) * 24 * 60 * 60) --time different in second
          into l_diff
          from shex_booking_queue b
         where b.batch_no = l_batch_no
           and rownum = 1;

        l_line := 10230;
        select to_number(get_param('PROCESS_QUEUE_TIME_IN_SEC'))
          into l_PROCESS_QUEUE_TIME_IN_SEC
          from dual;

        IF l_diff > l_PROCESS_QUEUE_TIME_IN_SEC then
          --060618 LC:if it is taking more than 10 second, then update the shex_booking_queue table
          l_line := 10240;
          update shex_booking_queue q
             set q.batch_status_code = l_unknownError,
                 q.batch_msg         = l_unknownErrorMsg
           where q.batch_no = l_batch_no;

          l_line := 10250;
          shex_exception_handler_PKG.log_error('SHEX_SEA_WS_CONFIRM',
                                               'Inside While Loop',
                                               sqlcode,
                                               sqlerrm,
                                               'line: ' || l_line ||
                                               ' batch_no: ' || l_batch_no ||
                                               ' tour_dtl_pk: ' ||
                                               l_tour_dtl_pk || 'l_diff: ' ||
                                               l_diff,
                                               'NOMAIL');

          commit;

          exit;
        end if;

      exception
        when others then

          shex_exception_handler_PKG.log_error('SHEX_SEA_WS_CONFIRM',
                                               'Inside While Loop2',
                                               sqlcode,
                                               sqlerrm,
                                               'line: ' || l_line ||
                                               ' batch_no: ' || l_batch_no ||
                                               ' tour_dtl_pk: ' ||
                                               l_tour_dtl_pk,
                                               'NOMAIL');
      END;

    end loop;

    l_line := 10260;
    update shex_booking_queue b
       set b.batch_sale_total =
           (select sum(c.sale_price)
              from shex_booking_queue c
             where b.batch_no = c.batch_no)
     where b.batch_no = l_batch_no;
    commit;

    --05232016 copied the data over to the final table in one row
    for j in (select *
                from SHEX_BOOKING_queue q
               where q.batch_no = l_batch_no) loop

      l_counter_loop := l_counter_loop + 1;

      IF (l_counter_loop = 1) then
        l_line := 10270 + l_counter_loop;
        insert into shex_booking_confirmed
          (batch_no,
           voyage_no,
           tour_dtl_pk,
           tour_subcode,
           ticket_count,
           batch_status_code,
           batch_msg,
           batch_sale_total,
           confirmation_code,
           apex_session_id,
           charged_to,
           pax1_booking_no,
           pax1_status,
           pax1_type,
           pax1_ticket_type,
           pax1_sale_price,
           pax1_pax_name,
           device) --- rnp 7/15/2016
        values
          (j.batch_no,
           j.voyage_no,
           j.tour_dtl_pk,
           j.tour_subcode,
           j.ticket_count,
           j.batch_status_code,
           j.batch_msg,
           j.batch_sale_total,
           j.confirmation_code,
           j.apex_session_id,
           j.charged_to,
           j.pax_booking_no,
           j.pax_status,
           j.pax_type,
           j.ticket_type,
           j.sale_price,
           j.pax_name,
           j.device); --- rnp 7/15/2016
      ELSIF (l_counter_loop = 2) then
        l_line := 10280 + l_counter_loop;
        update shex_booking_confirmed
           set pax2_booking_no  = j.pax_booking_no,
               pax2_status      = j.pax_status,
               pax2_type        = j.pax_type,
               pax2_ticket_type = j.ticket_type,
               pax2_sale_price  = j.sale_price,
               pax2_pax_name    = j.pax_name --- rnp 7/15/2016
         where batch_no = l_batch_no;

      ELSIF (l_counter_loop = 3) then
        l_line := 10290 + l_counter_loop;
        update shex_booking_confirmed
           set pax3_booking_no  = j.pax_booking_no,
               pax3_status      = j.pax_status,
               pax3_type        = j.pax_type,
               pax3_ticket_type = j.ticket_type,
               pax3_sale_price  = j.sale_price,
               pax3_pax_name    = j.pax_name --- rnp 7/15/2016
         where batch_no = l_batch_no;

      ELSe
        l_line := 10300 + l_counter_loop;
        update shex_booking_confirmed
           set pax4_booking_no  = j.pax_booking_no,
               pax4_status      = j.pax_status,
               pax4_type        = j.pax_type,
               pax4_ticket_type = j.ticket_type,
               pax4_sale_price  = j.sale_price,
               pax4_pax_name    = j.pax_name --- rnp 7/15/2016
         where batch_no = l_batch_no;

      end if;
    end loop;
    commit;
    l_line := 10310;
    select batch_no,
           voyage_no,
           tour_dtl_pk,
           tour_subcode,
           ticket_count,
           batch_status_code,
           batch_msg,
           confirmation_code,
           apex_session_id,
           charged_to,
           pax1_booking_no,
           pax1_status,
           pax1_type,
           pax1_ticket_type,
           pax1_sale_price,
           pax2_booking_no,
           pax2_status,
           pax2_type,
           pax2_ticket_type,
           pax2_sale_price,
           pax3_booking_no,
           pax3_status,
           pax3_type,
           pax3_ticket_type,
           pax3_sale_price,
           pax4_booking_no,
           pax4_status,
           pax4_type,
           pax4_ticket_type,
           pax4_sale_price,
           --- rnp 7/15/2016
           pax1_pax_name,
           pax2_pax_name,
           pax3_pax_name,
           pax4_pax_name,
           batch_sale_total
      into v_batch_no,
           v_voyage_no,
           v_tour_dtl_pk,
           v_tour_subcode,
           v_ticket_count,
           v_batch_status_code,
           v_batch_msg,
           v_confirmation_code,
           v_apex_session_id,
           v_charged_to,
           v_pax1_booking_no,
           v_pax1_status,
           v_pax1_type,
           v_pax1_ticket_type,
           v_pax1_sale_price,
           v_pax2_booking_no,
           v_pax2_status,
           v_pax2_type,
           v_pax2_ticket_type,
           v_pax2_sale_price,
           v_pax3_booking_no,
           v_pax3_status,
           v_pax3_type,
           v_pax3_ticket_type,
           v_pax3_sale_price,
           v_pax4_booking_no,
           v_pax4_status,
           v_pax4_type,
           v_pax4_ticket_type,
           v_pax4_sale_price,
           --- rnp 7/15/2016
           v_pax1_pax_name,
           v_pax2_pax_name,
           v_pax3_pax_name,
           v_pax4_pax_name,

           v_batch_sale_total
      from shex_booking_confirmed
     where batch_no = l_batch_no;

    l_line := 10320;
    update shex_booking_confirmed q
       set q.json_output =
           (select '{"items":[{' || '"voyage_no":"' || v_voyage_no || '"' ||
                   ',"batch_no":"' || v_batch_no || '"' ||
                   ',"batch_status_code":"' || v_batch_status_code || '"' ||
                   ',"confirmation_code":"' || v_confirmation_code || '"' ||
                   ',"batch_msg":"' || v_batch_msg || '"' ||
                   ',"batch_sale_total":"' || v_batch_sale_total || '"' ||
                   ',"payer_booking_no":"' || v_charged_to || '"' ||
                   ',"tour_dtl_pk":"' || v_tour_dtl_pk || '"' ||
                   ',"tour_subcode":"' || v_tour_subcode || '"' ||
                   ',"pax1_pax_name":"' || v_pax1_pax_name || '"' ||
                   ',"pax1_booking_no":"' || v_pax1_booking_no || '"' ||
                   ',"pax1_status":"' || v_pax1_status || '"' ||
                   ',"pax1_type":"' || v_pax1_type || '"' ||
                   ',"pax1_ticket_type":"' || v_pax1_ticket_type || '"' ||
                   ',"pax1_sale_price":"' || v_pax1_sale_price || '"' ||
                   ',"pax2_pax_name":"' || v_pax2_pax_name || '"' ||
                   ',"pax2_booking_no":"' || v_pax2_booking_no || '"' ||
                   ',"pax2_status":"' || v_pax2_status || '"' ||
                   ',"pax2_type":"' || v_pax2_type || '"' ||
                   ',"pax2_ticket_type":"' || v_pax2_ticket_type || '"' ||
                   ',"pax2_sale_price":"' || v_pax2_sale_price || '"' ||
                   ',"pax3_pax_name":"' || v_pax3_pax_name || '"' ||
                   ',"pax3_booking_no":"' || v_pax3_booking_no || '"' ||
                   ',"pax3_status":"' || v_pax3_status || '"' ||
                   ',"pax3_type":"' || v_pax3_type || '"' ||
                   ',"pax3_ticket_type":"' || v_pax3_ticket_type || '"' ||
                   ',"pax3_sale_price":"' || v_pax3_sale_price || '"' ||
                   ',"pax4_pax_name":"' || v_pax4_pax_name || '"' ||
                   ',"pax4_booking_no":"' || v_pax4_booking_no || '"' ||
                   ',"pax4_status":"' || v_pax4_status || '"' ||
                   ',"pax4_type":"' || v_pax4_type || '"' ||
                   ',"pax4_ticket_type":"' || v_pax4_ticket_type || '"' ||
                   ',"pax4_sale_price":"' || v_pax4_sale_price || '"' ||
                   '}] }' as json
              from dual)
     where batch_no = l_batch_no;

    commit;

    l_line := 10330;
    select c.json_output
      into json_output
      from shex_booking_confirmed c
     where c.batch_no = l_batch_no;

    --htp.p(json_output);
    /* 11/05/2024 pc28624: Added to return JSON object instead of text */
    apex_json.open_object;
    apex_json.open_array('items');
    apex_json.open_object;
    apex_json.write('voyage_no', v_voyage_no);
    apex_json.write('batch_no', v_batch_no);
    apex_json.write('batch_status_code', v_batch_status_code);
    apex_json.write('confirmation_code', v_confirmation_code);
    apex_json.write('batch_msg', v_batch_msg);
    apex_json.write('batch_sale_total', v_batch_sale_total);
    apex_json.write('payer_booking_no', v_charged_to);
    apex_json.write('tour_dtl_pk', v_tour_dtl_pk);
    apex_json.write('tour_subcode', v_tour_subcode);
    apex_json.write('pax1_pax_name', v_pax1_pax_name);
    apex_json.write('pax1_booking_no', v_pax1_booking_no);
    apex_json.write('pax1_status', v_pax1_status);
    apex_json.write('pax1_type', v_pax1_type);
    apex_json.write('pax1_ticket_type', v_pax1_ticket_type);
    apex_json.write('pax1_sale_price', v_pax1_sale_price);
    apex_json.write('pax2_pax_name', v_pax2_pax_name);
    apex_json.write('pax2_booking_no', v_pax2_booking_no);
    apex_json.write('pax2_status', v_pax2_status);
    apex_json.write('pax2_type', v_pax2_type);
    apex_json.write('pax2_ticket_type', v_pax2_ticket_type);
    apex_json.write('pax2_sale_price', v_pax2_sale_price);
    apex_json.write('pax3_pax_name', v_pax3_pax_name);
    apex_json.write('pax3_booking_no', v_pax3_booking_no);
    apex_json.write('pax3_status', v_pax3_status);
    apex_json.write('pax3_type', v_pax3_type);
    apex_json.write('pax3_ticket_type', v_pax3_ticket_type);
    apex_json.write('pax3_sale_price', v_pax3_sale_price);
    apex_json.write('pax4_pax_name', v_pax4_pax_name);
    apex_json.write('pax4_booking_no', v_pax4_booking_no);
    apex_json.write('pax4_status', v_pax4_status);
    apex_json.write('pax4_type', v_pax4_type);
    apex_json.write('pax4_ticket_type', v_pax4_ticket_type);
    apex_json.write('pax4_sale_price', v_pax4_sale_price);
    apex_json.close_object;
    apex_json.close_array;
    apex_json.close_object;

  else
    if l_batch_time_conflict != 0 then
      --if there are conflict, output json
      /*if batch_conflict !=0 (1012) elsif duplicate in Q, then error 1011,  else unknown 1030*/
   -- l_line := 10340;
      select '{"items":[{' || '"batch_status_code":"' || l_timeConf || '"' ||
             ',"batch_msg":"' || l_timeConfmsg || '"' || '}] }'
        into l_json
        from dual;

     -- htp.p(l_json);
    /* 11/05/2024 pc28624: Added to return JSON object instead of text */
        apex_json.open_object;
        apex_json.open_array('items');
        apex_json.open_object;
        apex_json.write('batch_status_code', l_timeConf);
        apex_json.write('batch_msg', l_timeConfmsg);
        apex_json.close_object;
        apex_json.close_array;
        apex_json.close_object;

    elsif l_dup_in_queue = 'Y' then
  --  l_line := 10350;
      select '{"items":[{' || '"batch_status_code":"' || l_dupReservation || '"' ||
             ',"batch_msg":"' || l_dupReservationmsg || '"' || '}] }'
        into l_json
        from dual;

     --htp.p(l_json);
    /* 11/05/2024 pc28624: Added to return JSON object instead of text */
        apex_json.open_object;
        apex_json.open_array('items');
        apex_json.open_object;
        apex_json.write('batch_status_code', l_dupReservation);
        apex_json.write('batch_msg', l_dupReservationmsg);
        apex_json.close_object;
        apex_json.close_array;
        apex_json.close_object;

    else
      --unknown
  --  l_line := 10360;
      select '{"items":[{' || '"batch_status_code":"' || l_unknownError || '"' ||
             ',"batch_msg":"' || l_unknownErrormsg || '"' || '}] }'
        into l_json
        from dual;

      shex_exception_handler_PKG.log_error('SHEX_SEA_WS_CONFIRM',
                                           'Inside Else, unknown error',
                                           sqlcode,
                                           sqlerrm,
                                           'line: ' || l_line ||
                                           ' batch_no: ' || l_batch_no ||
                                           ' tour_dtl_pk: ' || l_tour_dtl_pk,
                                           'NOMAIL');
      --htp.p(l_json);
    /* 11/05/2024 pc28624: Added to return JSON object instead of text */
        apex_json.open_object;
        apex_json.open_array('items');
        apex_json.open_object;
        apex_json.write('batch_status_code', l_unknownError);
        apex_json.write('batch_msg', l_unknownErrormsg);
        apex_json.close_object;
        apex_json.close_array;
        apex_json.close_object;

    end if;
  end if;

exception
  when others then

    --06122018 LC
 --   l_line := 10370;
    select '{"items":[{' || '"batch_status_code":"' || l_unknownError || '"' ||
           ',"batch_msg":"' || l_unknownErrormsg || '"' || '}] }'
      into l_json
      from dual;

    --htp.p(l_json);

    /* 11/05/2024 pc28624: Added to return JSON object instead of text */
        apex_json.open_object;
        apex_json.open_array('items');
        apex_json.open_object;
        apex_json.write('batch_status_code', l_unknownError);
        apex_json.write('batch_msg', l_unknownErrormsg);
        apex_json.close_object;
        apex_json.close_array;
        apex_json.close_object;

    shex_exception_handler_PKG.log_error('SHEX_SEA_WS_CONFIRM',
                                         'unknow error in exception',
                                         sqlcode,
                                         sqlerrm,
                                         'line: ' || l_line ||
                                         ' batch_no: ' || l_batch_no ||
                                         ' tour_dtl_pk: ' || l_tour_dtl_pk,
                                         'NOMAIL');
end shex_sea_ws_confirm_json;

/
