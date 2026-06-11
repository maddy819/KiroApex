--------------------------------------------------------
--  DDL for Procedure HTTP_REQUEST
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "SBSAPEX"."HTTP_REQUEST" (

  /*******************************************************************************
    Author : Patrick Bélanger, Insum Solutions
    Date : 01/20/2014
    Description : Procedure used to make http request (GET l).

    Author : Patrick Bélanger, Insum Solutions
    Date : 12/18/2014
    Description : -  Added the UTF-8 charset specification to the header and body.
                  -  Now getting the length from a conversion of the clob to a blob
                     as we want the number of bytes, not characters.
    05/05/2015 STee: Updated max value (l_len) for looping due to foreign language constraints.
    03/15/2022 LC:   Added an extra param:l_https_host to utl_http.begin_request for DB 12
   *******************************************************************************/

    p_url_in                IN   VARCHAR2,
    p_data_in               IN   CLOB,
    p_data_out              OUT  CLOB,
    p_method                IN   VARCHAR2 DEFAULT 'POST',
    p_data_type             IN   VARCHAR2 DEFAULT 'text/xml',
    p_data_type_response    IN   VARCHAR2 DEFAULT 'text/xml',
    p_proxy_in              IN   VARCHAR2 DEFAULT NULL,
    p_no_proxy_domains_in   IN   VARCHAR2 DEFAULT NULL,
    p_username_in           IN   VARCHAR2 DEFAULT NULL,
    p_password_in           IN   VARCHAR2 DEFAULT NULL,
    p_wallet_path           IN   VARCHAR2 DEFAULT NULL,
    p_wallet_pwd            IN   VARCHAR2 DEFAULT NULL,
    p_module_name           IN   VARCHAR2 DEFAULT NULL
 )
IS
  l_http_req  utl_http.req;
  l_http_resp utl_http.resp;
  v_msg       varchar2(200);
  l_len       number;
  l_https_host varchar2(200);
  l_line      number;
  --l_start number;
  --l_end number;

  -- Converts the clob into a blob to get number of bytes instead of characters.
  FUNCTION get_clob_bytes (p_clob in clob)
  return integer as
    l_blob blob;
    l_dest_offset integer := 1;
    l_src_offset integer := 1;
    l_lang_context integer := dbms_lob.default_lang_ctx;
    l_warning integer := dbms_lob.warn_inconvertible_char;
  BEGIN
    dbms_lob.createtemporary(l_blob, true);
    dbms_lob.converttoblob(
      dest_lob => l_blob,
      src_clob => p_clob,
      amount => dbms_lob.lobmaxsize,
      dest_offset => l_dest_offset,
      src_offset => l_src_offset,
      blob_csid => nls_charset_id('AL32UTF8'),
      lang_context => l_lang_context,
      warning => l_warning
    );
    return dbms_lob.getlength(l_blob);
  END get_clob_bytes;

BEGIN
  l_line := 10100;
/*  if p_module_name is not null then*/
    /*logger_user.*/ --logger.log(p_text => p_data_in, p_scope => p_module_name||':req:'||p_url_in, p_extra => null);
    /*logger_user.*/--logger.time_reset;
    /*logger_user.*/--logger.time_start(p_module_name);
  /*end if;*/

   --03152022 LC add the https_host for db version 12
   select get_param('WS_HTTPS_HOST')
   into l_https_host
   from dual;

  --l_start := dbms_utility.get_time();

  -- When going through a firewall, pass requests through this host.
  -- Specify sites inside the firewall that don't need the proxy host.
  l_line := 10200;
  if (p_proxy_in is not null) and (p_no_proxy_domains_in is not null) then
     utl_http.set_proxy (p_proxy_in, p_no_proxy_domains_in);
  end if;

  -- Ask UTL_HTTP not to raise an exception for 4xx and 5xx status codes,
  -- rather than just returning the text of the error page.
  l_line := 10300;
  utl_http.set_response_error_check (false);

  -- Set Oracle Wallet Path
  l_line := 10400;
      utl_http.set_wallet (p_wallet_path, p_wallet_pwd);

  -- Set persistent connection
  l_line := 10500;
  utl_http.set_persistent_conn_support(true);

  -- Begin the post request

  l_line := 10600;
  l_http_req := utl_http.begin_request (p_url_in, p_method,https_host => l_https_host); --03152022 LC add the https_host for db version 12
  -- Set the charset of the body
  l_line := 10700;
  utl_http.set_body_charset(l_http_req, 'UTF-8');

  -- Set the HTTP request headers
  l_line := 10800;
  utl_http.set_header (l_http_req, 'User-Agent', 'Mozilla/4.0');
  utl_http.set_header (l_http_req, 'content-type', p_data_type || ';charset=UTF-8');
  utl_http.set_header (l_http_req, 'content-length', get_clob_bytes(p_data_in));

  -- If it's a POST, add the accept header
  l_line := 10900;
  if p_method = 'POST' then
    utl_http.set_header (l_http_req, 'accept', p_data_type_response);
  end if;

  -- Specify a user ID and password for pages that require them.
  l_line := 11000;
  if p_username_in is not null then
     utl_http.set_authentication (l_http_req, p_username_in, p_password_in);
  end if;

  l_len := length(p_data_in);
 /*  if l_len > 32767 then
     l_len := ceil(l_len/32500);
     for i in 1..l_len loop
        -- Write the data to the body of the HTTP request
         utl_http.write_text (l_http_req, substr(p_data_in, 32500*i-32499,32500));
     end loop;*/
  -- 05/05/2015 STee: Updated max value (l_len) for looping due to foreign language constraints.
/* -- 08/10/2015 STee: Updated length from 25000 to 20000
  if l_len > 25000 then
     l_len := ceil(l_len/25000);
     for i in 1..l_len loop
        -- SHEX_PRINT_PKG.shex_ws_log('SBSAPEX', 'HTTP_LOOP', 'RESPONSE: '||to_char(l_len)||' TRACE: '||DBMS_UTILITY.FORMAT_ERROR_BACKTRACE()||' DATA_IN: '||p_data_in, ' DATA_OUT: '||p_data_out, NULL, NULL, NULL);
        -- Write the data to the body of the HTTP request
         utl_http.write_text (l_http_req, substr(p_data_in, 25000*i-24999,25000));
     end loop;*/
  l_line := 11100;
  if l_len > 20000 then
     l_len := ceil(l_len/20000);
     for i in 1..l_len loop
        -- SHEX_PRINT_PKG.shex_ws_log('SBSAPEX', 'HTTP_LOOP', 'RESPONSE: '||to_char(l_len)||' TRACE: '||DBMS_UTILITY.FORMAT_ERROR_BACKTRACE()||' DATA_IN: '||p_data_in, ' DATA_OUT: '||p_data_out, NULL, NULL, NULL);
        -- Write the data to the body of the HTTP request
         utl_http.write_text (l_http_req, substr(p_data_in, 20000*i-19999,20000));
     end loop;
  else
   -- SHEX_PRINT_PKG.shex_ws_log('SBSAPEX', 'HTTP_NO_LOOP', 'RESPONSE: '||to_char(l_len)||' TRACE: '||DBMS_UTILITY.FORMAT_ERROR_BACKTRACE()||' DATA_IN: '||p_data_in, ' DATA_OUT: '||p_data_out, NULL, NULL, NULL);
   -- Write the data to the body of the HTTP request
     utl_http.write_text (l_http_req, p_data_in);
  end if;

-- Write the data to the body of the HTTP request
-- utl_http.write_text (l_http_req, p_data_in);

  -- Process the request and get the response.
  l_line := 11200;
  l_http_resp := utl_http.get_response (l_http_req);

  BEGIN
    loop
      utl_http.read_text (r => l_http_resp, data => v_msg);
      p_data_out := p_data_out || v_msg;
    end loop;
  EXCEPTION
    when utl_http.end_of_body then
      null;
  END;

  l_line := 11300;
  utl_http.end_response ( r => l_http_resp );


/*  if p_module_name is not null then
    logger_user.logger.time_stop(p_module_name);
    logger_user.logger.log(p_text => null, p_scope => p_module_name||':resp:'||p_url_in, p_extra => p_data_out);
  end if;*/

/*  l_end := dbms_utility.get_time();
 insert into insum_trace (trace_date, trace_desc, trace_ts) values (sysdate, p_url_in || ' : ' || to_char(l_end - l_start)||' : '||to_char(l_http_resp.status_code), systimestamp);
  dbms_output.put_line(l_http_resp.status_code);*/

EXCEPTION
  when others then
    SHEX_PRINT_PKG.shex_ws_log('SBSAPEX', 'HTTP_LAST', 'RESPONSE: [' || l_line || ']'||to_char(l_len)||' TRACE: '||DBMS_UTILITY.FORMAT_ERROR_BACKTRACE()||' DATA_IN: '||p_data_in, ' DATA_OUT: '||p_data_out, NULL, NULL, NULL);
    utl_http.end_response (l_http_resp);
    raise;
END HTTP_REQUEST;

/
