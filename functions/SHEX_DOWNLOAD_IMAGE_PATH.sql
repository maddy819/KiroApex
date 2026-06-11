--------------------------------------------------------
--  DDL for Function SHEX_DOWNLOAD_IMAGE_PATH
--------------------------------------------------------

  CREATE OR REPLACE EDITIONABLE FUNCTION "SBSAPEX"."SHEX_DOWNLOAD_IMAGE_PATH" 
  (p_tour_subcode shex_tourmstr_dtl.tour_subcode%TYPE)
RETURN VARCHAR2
AS
  l_shex_image_id shex_image.shex_image_id%TYPE;
  l_url VARCHAR2(4000);
BEGIN
  BEGIN
    SELECT shex_image_id
    INTO l_shex_image_id
    FROM shex_image
    WHERE filename LIKE SUBSTR(p_tour_subcode, 1, 3) || '_' || SUBSTR(p_tour_subcode, 4, 3) || '_1%';
  EXCEPTION
  WHEN OTHERS THEN
    l_shex_image_id := 0;
  END;

  --l_url := APEX_UTIL.HOST_URL() || '/ords/sbsapex/get_shex_image/' || l_shex_image_id;
  l_url := APEX_UTIL.HOST_URL() || '/apex/sbsapex/get_shex_image/' || l_shex_image_id;

  IF l_shex_image_id = 0 THEN
    l_url := v('WORKSPACE_IMAGES') || 'not-available.png';
  END IF;

RETURN l_url;

EXCEPTION
WHEN OTHERS THEN
  RETURN l_url;
END shex_download_image_path;

/
