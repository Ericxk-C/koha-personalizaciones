SELECT 
    authid, 
    datecreated, 
    authtypecode, 
    CONCAT(
        ExtractValue(marcxml, '//datafield[@tag="100"]/*'), -- PERSO_NAME
        ExtractValue(marcxml, '//datafield[@tag="110"]/*'), -- CORPO_NAME
        ExtractValue(marcxml, '//datafield[@tag="111"]/*'), -- MEETI_NAME
        ExtractValue(marcxml, '//datafield[@tag="148"]/*'), -- CHRON_TERM
        ExtractValue(marcxml, '//datafield[@tag="150"]/*'), -- TOPIC_TERM
        ExtractValue(marcxml, '//datafield[@tag="151"]/*'), -- GEOGR_NAME
        ExtractValue(marcxml, '//datafield[@tag="155"]/*')  -- GENRE/FORM
    ) AS main_heading
FROM `auth_header`
WHERE datecreated BETWEEN <<Fecha_inicio (YYYY-MM-DD)>> AND <<Fecha_Final (YYYY-MM-DD)>>
    AND ExtractValue(marcxml, '//datafield[@tag="100"]/*') IS NOT NULL
    AND ExtractValue(marcxml, '//datafield[@tag="100"]/*') != ''
ORDER BY datecreated, authtypecode, main_heading