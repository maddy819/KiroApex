--------------------------------------------------------
--  DDL for Procedure DOWNLOAD_IR_CSV
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "SBSAPEX"."DOWNLOAD_IR_CSV" (p_app_id in NUMBER,
                                             p_page_id in NUMBER, p_param in VARCHAR2) IS
  l_mime_type         varchar2(100) := 'application/vnd.ms-excel';
  l_category_id       number;
  l_blob              blob;
  l_temp_blob         blob;
  l_raw_chunk         raw(32767);
  l_report_columns    APEX_APPLICATION_PAGE_IR_RPT.REPORT_COLUMNS%type;
  l_report_id         number;
  l_line_value        varchar2(32767);
  l_cursor            integer default dbms_sql.open_cursor;
  l_columnValue       varchar2(2000);
  l_status            integer;
  l_colCnt            number default 0;
  l_separator         varchar2(1) := ',';
  l_text_delimiter    varchar2(1) := '"';
  l_report            apex_ir.t_report;
  l_query             varchar2(32767);
  l_region_id         apex_application_page_regions.region_id%type;
  l_region_name       apex_application_page_regions.region_name%type;
  l_report_colums     varchar2(500);
  l_posi              number;
  l_header            varchar2(32000);
  l_report_label      varchar2(500);
  l_nbr_header        number;

  BEGIN

    --  Find the id and name of interactive Report from Apex metadata
    select region_id,
           region_name
      into l_region_id,
           l_region_name
      from apex_application_page_regions
     where page_id = p_page_id
       and application_id = p_app_id
       and source_type = 'Interactive Report';

    -- Get the last viewed intertive report view of current session
    l_report_id := APEX_IR.GET_LAST_VIEWED_REPORT_ID (p_page_id => p_page_id, p_region_id => l_region_id);

    -- Get the query from the current report
    l_report := APEX_IR.GET_REPORT (p_page_id => p_page_id, p_region_id => l_region_id);
    l_query := l_report.sql_query;

    -- Get the header Alias from Apex metadata (each field is separate with : )
    select report_columns
     into l_report_colums
      from APEX_APPLICATION_PAGE_IR_RPT
     where report_id = l_report_id;

    if  substr(l_report_colums,length (l_report_colums),1) != ':' then
         l_report_colums := l_report_colums || ':';
    end if;

    --  Initilize the header string and the number of header
    l_nbr_header := 0 ;
    l_header := '';

    --  Loop into the string alias for get the label of each alias
    for i in 1..200
    loop

      l_posi := instr(l_report_colums,':');

      --  get the label reference by alias from Apex metadata
      select report_label
       into l_report_label
        from apex_application_page_ir_col
       where region_id = l_region_id
       and column_alias = substr(l_report_colums,1,l_posi-1);

      --  built the header of csv except for the space () html like input and skip_header (if the label is specified like this)
      if substr(l_report_label,1,6) != '<input' and l_report_label != '' and l_report_label != 'skip_header'  then
         l_header := l_header || '"' || l_report_label  || '",';
         l_nbr_header := l_nbr_header + 1;
      end if;


      exit when l_posi = length(l_report_colums);

      --  Clear the previous colums
      l_report_colums := substr(l_report_colums,l_posi+1);

    end loop;

    --  Clear the last ,
    l_header := substr(l_header,1,length(l_header)-1);


    --  Clear BR from header label
    l_header:= replace(l_header, '<br>', ' ');
    l_header:= replace(l_header, '</br>', ' ');

    --  replace the bind variable of the query
    for i in 1..l_report.binds.count
    loop
        l_query:= replace(l_query,':'||l_report.binds(i).name,''''||l_report.binds(i).value||'''');
    end loop;

    dbms_lob.createtemporary(l_blob, TRUE);

    --  Header
    l_raw_chunk := utl_raw.cast_to_raw(l_region_name || ' (Voyage: ' || p_param || ') Report Created on ' || to_char(sysdate, 'MM/DD/YYYY HH:MIAM') || chr(13) || chr(10) ||
                                       l_header ||chr(13) || chr(10));
    l_temp_blob := l_raw_chunk;
    dbms_lob.writeappend(l_blob, dbms_lob.getlength(l_temp_blob), l_temp_blob);
    dbms_sql.parse( l_cursor, l_query, dbms_sql.native );

    --  built hte cursor
    for i in 1 .. l_nbr_header loop
      begin
          dbms_sql.define_column( l_cursor, i,
                                  l_columnValue, 2000 );
          l_colCnt := i;
      exception
          when others then
              if ( sqlcode = -1007 ) then exit;
              else
                  raise;
              end if;
      end;
    end loop;

    --  Reset the cursor
    dbms_sql.define_column( l_cursor, 1,
                          l_columnValue, 2000 );

    --  execute the query
    l_status := dbms_sql.execute(l_cursor);


    loop

      --  Exit when all the rows are fetched
      exit when ( dbms_sql.fetch_rows(l_cursor) <= 0 );
      for i in 1 .. l_colCnt loop

        --  Fetch the value
        dbms_sql.column_value( l_cursor, i,
                               l_columnValue );

        -- no separator on first column
        if i = 1 then
          l_line_value := l_line_value || l_text_delimiter || l_columnValue || l_text_delimiter;
        else
          l_line_value := l_line_value || l_separator || l_text_delimiter || l_columnValue || l_text_delimiter;
        end if;

      end loop;

      --  replace the html span in the rows
      l_line_value:= replace(l_line_value, '<span>', ' ');
      l_line_value:= replace(l_line_value, '</span>', ' ');

      --  create the blob
      l_raw_chunk := utl_raw.cast_to_raw( l_line_value  ||chr(13) || chr(10));
      l_temp_blob := l_raw_chunk;
      dbms_lob.writeappend(l_blob, dbms_lob.getlength(l_temp_blob), l_temp_blob);
      l_line_value := '';

    end loop;

    dbms_sql.close_cursor(l_cursor);

    --  Set up HTTP header
    --
    --  Use an NVL around the mime type and
    --  If it is a null set it to application/octect
    --  Application/octect may launch a download window from windows
    owa_util.mime_header( 'application/octet', FALSE );

    -- Set the size so the browser knows how much to download
    htp.p('Content-length: ' || dbms_lob.getlength(l_blob));

    --  The filename will be used by the browser if the users does a save as
    --  All HTTP date/time stamps MUST be represented in Greenwich Mean Time (GMT)
    --  htp.p('Expires: ' || TO_CHAR(NEW_TIME(sysdate + 1/24,'EDT','GMT'),'FMDy, DD Month YYYY HH24:MI:SS') || ' GMT');

    htp.p('Content-Disposition: attachment; filename="' || l_region_name || ' - ' || to_char(sysdate, 'YYYYMMDDHH24MISS') || '.csv"');

    --  Close the headers
    owa_util.http_header_close;

    --  Download the BLOB
    wpg_docload.download_file( l_blob );
  END download_ir_csv;

/
