SELECT
ExtractValue(metadata,'//datafield[@tag="100"]/subfield[@code="a"]') as Autor,
ExtractValue(metadata,'//datafield[@tag="110"]/subfield[@code="a"]') as Autor_institucional,
ExtractValue(metadata,'//datafield[@tag="110"]/subfield[@code="b"]') as Unidad_subordinada,
ExtractValue(metadata,'//datafield[@tag="111"]/subfield[@code="a"]') as Reunion,
ExtractValue(metadata,'//datafield[@tag="245"]/subfield[@code="a"]') as Título,
ExtractValue(metadata,'//datafield[@tag="245"]/subfield[@code="b"]') as Resto_título,
ExtractValue(metadata,'//datafield[@tag="260"]/subfield[@code="c"]') as Fecha_publicación,
ExtractValue(metadata,'//datafield[@tag="264"]/subfield[@code="c"]') as Fecha_producción,
items.homebranch as Ubicación_permanente,
items.holdingbranch as Ubicación_actual,
ExtractValue(metadata, '//datafield[@tag="556"]/subfield[@code="a"][1]') AS Facultad_1,
ExtractValue(metadata, '//datafield[@tag="556"]/subfield[@code="b"][1]') AS Grado_1,
ExtractValue(metadata, '//datafield[@tag="556"]/subfield[@code="c"][1]') AS Cod_de_programa_1,
ExtractValue(metadata, '//datafield[@tag="556"]/subfield[@code="a"][2]') AS Facultad_2,
ExtractValue(metadata, '//datafield[@tag="556"]/subfield[@code="b"][2]') AS Grado_2,
ExtractValue(metadata, '//datafield[@tag="556"]/subfield[@code="c"][2]') AS Cod_de_programa_2,
ExtractValue(metadata, '//datafield[@tag="556"]/subfield[@code="a"][3]') AS Facultad_3,
ExtractValue(metadata, '//datafield[@tag="556"]/subfield[@code="b"][3]') AS Grado_3,
ExtractValue(metadata, '//datafield[@tag="556"]/subfield[@code="c"][3]') AS Cod_de_programa_3,
ExtractValue(metadata, '//datafield[@tag="556"]/subfield[@code="a"][4]') AS Facultad_4,
ExtractValue(metadata, '//datafield[@tag="556"]/subfield[@code="b"][4]') AS Grado_4,
ExtractValue(metadata, '//datafield[@tag="556"]/subfield[@code="c"][4]') AS Cod_de_programa_4,
ExtractValue(metadata, '//datafield[@tag="556"]/subfield[@code="a"][5]') AS Facultad_5,
ExtractValue(metadata, '//datafield[@tag="556"]/subfield[@code="b"][5]') AS Grado_5,
ExtractValue(metadata, '//datafield[@tag="556"]/subfield[@code="c"][5]') AS Cod_de_programa_5,

ExtractValue(metadata,'//controlfield[@tag="001"]') as Número_control, COUNT(*) AS Total_de_items
FROM
    biblio_metadata
LEFT JOIN
    items ON biblio_metadata.biblionumber = items.biblionumber
WHERE items.homebranch = <<Ubicación Permanente|branches>>
    AND items.holdingbranch = <<Ubicación Actual|branches>>
    AND items.itype = 'LIB'
GROUP BY
    Número_control
ORDER BY
    Total_de_items DESC
