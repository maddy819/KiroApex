--------------------------------------------------------
--  DDL for Procedure SHEX_DOWNLOAD_SHEX_IMAGE
--------------------------------------------------------
set define off;

  CREATE OR REPLACE EDITIONABLE PROCEDURE "SBSAPEX"."SHEX_DOWNLOAD_SHEX_IMAGE" 
  (p_shex_image_id shex_image.shex_image_id%TYPE)
AS
  l_mime_type shex_image.mime_type%TYPE;
  l_length    NUMBER;
  l_file_name shex_image.filename%TYPE;
  l_file_blob shex_image.blob_file%TYPE;
BEGIN
  SELECT
    mime_type,
    blob_file,
    filename,
    DBMS_LOB.getlength(blob_file)
  INTO
    l_mime_type,
    l_file_blob,
    l_file_name,
    l_length
  FROM shex_image
  WHERE shex_image_id = p_shex_image_id;

  IF l_length > 0 THEN
    HTP.P('Content-length:' || l_length);
    HTP.P('Content-Disposition: attachment; filename="' || l_file_name || '"');
    OWA_UTIL.HTTP_HEADER_CLOSE;
    WPG_DOCLOAD.DOWNLOAD_FILE(l_file_blob);
  ELSE
    HTP.P('#WORKSPACE_IMAGE#not-available.png');
  END IF;

EXCEPTION
WHEN OTHERS THEN
  HTP.P('#WORKSPACE_IMAGE#not-available.png');
END shex_download_shex_image;

/
