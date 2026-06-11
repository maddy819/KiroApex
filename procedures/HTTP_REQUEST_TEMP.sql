--------------------------------------------------------
--  DDL for Procedure HTTP_REQUEST_TEMP
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "SBSAPEX"."HTTP_REQUEST_TEMP" (

  /*******************************************************************************
    Author : Patrick Bélanger, Insum Solutions
    Date : 01/20/2014
    Description : Procedure used to make http request (GET ).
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
  v_msg       varchar2(80);
  l_len       number;

BEGIN
  if p_module_name is not null then
    null;
/*  logger_user.logger.log(p_text => p_data_in, p_scope => p_module_name||':req:'||p_url_in, p_extra => null);
    logger_user.logger.time_reset;
    logger_user.logger.time_start(p_module_name);
*/  end if;

  -- When going through a firewall, pass requests through this host.
  -- Specify sites inside the firewall that don't need the proxy host.
  if (p_proxy_in is not null) and (p_no_proxy_domains_in is not null) then
     utl_http.set_proxy (p_proxy_in, p_no_proxy_domains_in);
  end if;

  -- Ask UTL_HTTP not to raise an exception for 4xx and 5xx status codes,
  -- rather than just returning the text of the error page.
  utl_http.set_response_error_check (false);

  -- Set Oracle Wallet Path
  utl_http.set_wallet (p_wallet_path, p_wallet_pwd);

  -- Set persistent connection
  utl_http.set_persistent_conn_support(true);

  -- Begin the post request
  l_http_req := utl_http.begin_request (p_url_in, p_method);

  -- Set the HTTP request headers
  utl_http.set_header (l_http_req, 'User-Agent', 'Mozilla/4.0');
  utl_http.set_header (l_http_req, 'content-type', p_data_type);
  utl_http.set_header (l_http_req, 'content-length', LENGTH (p_data_in));

  -- If it's a POST, add the accept header
  if p_method = 'POST' then
    utl_http.set_header (l_http_req, 'accept', p_data_type_response);
  end if;

  -- Specify a user ID and password for pages that require them.
  if p_username_in is not null then
     utl_http.set_authentication (l_http_req, p_username_in, p_password_in);
  end if;

  l_len := length(p_data_in);
  if l_len > 32767 then
     l_len := ceil(l_len/32500);
     for i in 1..l_len loop
         -- Write the data to the body of the HTTP request
         utl_http.write_text (l_http_req, substr(p_data_in, 32500*i-32499,32500));
     end loop;
  else
     -- Write the data to the body of the HTTP request
     utl_http.write_text (l_http_req, p_data_in);
  end if;

-- Write the data to the body of the HTTP request
-- utl_http.write_text (l_http_req, p_data_in);

  -- Process the request and get the response.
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

  utl_http.end_response ( r => l_http_resp );

  if p_module_name is not null then
    null;
/*    logger_user.logger.time_stop(p_module_name);
    logger_user.logger.log(p_text => null, p_scope => p_module_name||':resp:'||p_url_in, p_extra => p_data_out);
*/  end if;

/*EXCEPTION
  when others then
    utl_http.end_response (l_http_resp);
    raise;*/
END HTTP_REQUEST_TEMP;

/
