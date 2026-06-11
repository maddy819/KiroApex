--------------------------------------------------------
--  DDL for Procedure HTML_EMAIL
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "SBSAPEX"."HTML_EMAIL" (
    p_to            IN VARCHAR2,
    p_from          IN VARCHAR2,
    p_subject       IN VARCHAR2,
    p_text          IN VARCHAR2 DEFAULT NULL,
    p_html          IN VARCHAR2 DEFAULT NULL,
    p_smtp_hostname IN VARCHAR2,
    p_smtp_portnum  IN VARCHAR2)
IS
    l_boundary      VARCHAR2(255) DEFAULT 'a1b2c3d4e3f2g1';
    l_connection    utl_smtp.connection;
    l_body_html     CLOB := EMPTY_CLOB;  --This LOB will be the email message
    l_offset        NUMBER;
    l_ammount       NUMBER;
    l_temp          VARCHAR2(32767) DEFAULT NULL;
BEGIN
    l_connection := utl_smtp.open_connection( p_smtp_hostname, p_smtp_portnum );
    utl_smtp.helo( l_connection, p_smtp_hostname );
    utl_smtp.mail( l_connection, p_from );
    utl_smtp.rcpt( l_connection, p_to );

    l_temp := l_temp || 'MIME-Version: 1.0' ||  CHR(13) || CHR(10);
    l_temp := l_temp || 'To: ' || p_to || CHR(13) || CHR(10);
    l_temp := l_temp || 'From: ' || p_from || CHR(13) || CHR(10);
    l_temp := l_temp || 'Subject: ' || p_subject || CHR(13) || CHR(10);
    l_temp := l_temp || 'Reply-To: ' || p_from ||  CHR(13) || CHR(10);
    l_temp := l_temp || 'Content-Type: multipart/alternative; boundary=' ||
                         CHR(34) || l_boundary ||  CHR(34) || CHR(13) ||
                         CHR(10);

    ----------------------------------------------------
    -- Write the headers
    dbms_lob.createtemporary( l_body_html, FALSE, 10 );
    dbms_lob.WRITE(l_body_html,LENGTH(l_temp),1,l_temp);


    ----------------------------------------------------
    -- Write the text boundary
    l_offset := dbms_lob.getlength(l_body_html) + 1;
    l_temp   := '--' || l_boundary || CHR(13)||CHR(10);
    l_temp   := l_temp || 'content-type: text/plain; charset=us-ascii' ||
                  CHR(13) || CHR(10) || CHR(13) || CHR(10);
    dbms_lob.WRITE(l_body_html,LENGTH(l_temp),l_offset,l_temp);

    ----------------------------------------------------
    -- Write the plain text portion of the email
    l_offset := dbms_lob.getlength(l_body_html) + 1;
    dbms_lob.WRITE(l_body_html,LENGTH(p_text),l_offset,p_text);

    ----------------------------------------------------
    -- Write the HTML boundary
    l_temp   := CHR(13)||CHR(10)||CHR(13)||CHR(10)||'--' || l_boundary ||
                    CHR(13) || CHR(10);
    l_temp   := l_temp || 'content-type: text/html;' ||
                   CHR(13) || CHR(10) || CHR(13) || CHR(10);
    l_offset := dbms_lob.getlength(l_body_html) + 1;
    dbms_lob.WRITE(l_body_html,LENGTH(l_temp),l_offset,l_temp);

    ----------------------------------------------------
    -- Write the HTML portion of the message
    l_offset := dbms_lob.getlength(l_body_html) + 1;
    dbms_lob.WRITE(l_body_html,LENGTH(p_html),l_offset,p_html);

    ----------------------------------------------------
    -- Write the final html boundary
    l_temp   := CHR(13) || CHR(10) || '--' ||  l_boundary || '--' || CHR(13);
    l_offset := dbms_lob.getlength(l_body_html) + 1;
    dbms_lob.WRITE(l_body_html,LENGTH(l_temp),l_offset,l_temp);


    ----------------------------------------------------
    -- Send the email in 1900 byte chunks to UTL_SMTP
    l_offset  := 1;
    l_ammount := 1900;
    utl_smtp.open_data(l_connection);
    WHILE l_offset < dbms_lob.getlength(l_body_html) LOOP
        utl_smtp.write_data(l_connection,
                            dbms_lob.SUBSTR(l_body_html,l_ammount,l_offset));
        l_offset  := l_offset + l_ammount ;
        l_ammount := LEAST(1900,dbms_lob.getlength(l_body_html) - l_ammount);
    END LOOP;
    utl_smtp.close_data(l_connection);
    utl_smtp.quit( l_connection );
    dbms_lob.freetemporary(l_body_html);
END;

/
