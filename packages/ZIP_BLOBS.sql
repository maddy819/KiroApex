--------------------------------------------------------
--  DDL for Package ZIP_BLOBS
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE PACKAGE "SBSAPEX"."ZIP_BLOBS" AS
  PROCEDURE add1file(p_zipped_blob in out blob,
                     p_name        in varchar2,
                     p_content     in blob);
  PROCEDURE finish_zip(p_zipped_blob in out blob);
  PROCEDURE save_zip(p_zipped_blob in blob,
                     p_dir         in varchar2,
                     p_filename    in varchar2);

  function GET_BLOB_FROM_QUERY(p_query varchar2) return blob;
  PROCEDURE DOWNLOAD_ZIP_FILE(p_file_blob in out BLOB,
                              p_file_name in VARCHAR2);
  PROCEDURE GENERATE_ZIP(p_application_id in number,
                         p_page_id        in number,
                         p_param          in varchar2);
END zip_blobs;

/
