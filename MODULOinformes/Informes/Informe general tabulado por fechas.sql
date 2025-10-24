SELECT
ExtractValue(metadata,'//controlfield[@tag="001"]') as Número_control,
ExtractValue(metadata,'//datafield[@tag="035"]/subfield[@code="z"]') as ID,
ExtractValue(metadata,'//datafield[@tag="020"]/subfield[@code="a"]') as ISBN,
ExtractValue(metadata,'//datafield[@tag="100"]/subfield[@code="a"]') as Autor,
ExtractValue(metadata,'//datafield[@tag="110"]/subfield[@code="a"]') as Autor_institucional,
ExtractValue(metadata,'//datafield[@tag="110"]/subfield[@code="b"]') as Unidad_subordinada,
ExtractValue(metadata,'//datafield[@tag="111"]/subfield[@code="a"]') as Reunion,
ExtractValue(metadata,'//datafield[@tag="245"]/subfield[@code="a"]') as Título,
ExtractValue(metadata,'//datafield[@tag="245"]/subfield[@code="b"]') as Resto_título,
ExtractValue(metadata,'//datafield[@tag="260"]/subfield[@code="a"]') as Lugar_publicación,
ExtractValue(metadata,'//datafield[@tag="260"]/subfield[@code="b"]') as Nombre_editor,
ExtractValue(metadata,'//datafield[@tag="260"]/subfield[@code="c"]') as Fecha_publicación,
ExtractValue(metadata,'//datafield[@tag="264"]/subfield[@code="a"]') as Lugar_producción,
ExtractValue(metadata,'//datafield[@tag="264"]/subfield[@code="b"]') as Nombre_productor,
ExtractValue(metadata,'//datafield[@tag="264"]/subfield[@code="c"]') as Fecha_producción,
ExtractValue(metadata,'//datafield[@tag="250"]/subfield[@code="a"]') as Mención_edición,
ExtractValue(metadata,'//datafield[@tag="700"]/subfield[@code="a"]') as Nombre_personal_secundario,
ExtractValue(metadata,'//datafield[@tag="710"]/subfield[@code="a"]') as Autor_institucional_secundario,
ExtractValue(metadata,'//datafield[@tag="710"]/subfield[@code="b"]') as Unidad_subordinada,
ExtractValue(metadata,'//datafield[@tag="910"]/subfield[@code="a"]') as Catalogador,
ExtractValue(metadata,'//datafield[@tag="910"]/subfield[@code="b"]') as Fecha,
items.homebranch as Ubicación_permanente,
items.holdingbranch as Ubicación_actual,
items.permanent_location as ubicación_Espacial,
items.itemcallnumber as Signatura,
items.dateaccessioned as Fecha_de_ingreso,
items.barcode as Código_de_barras,
(IF(items.onloan IS NULL,' Disponible ' , ' Prestado ')) as Estado
FROM biblio_metadata
LEFT JOIN items ON (biblio_metadata.biblionumber=items.biblionumber)
WHERE items.homebranch = <<Ubiación Permanente|branches>>
AND items.holdingbranch = <<Ubiación Actual|branches>>
AND items.itype = <<Tipo de ítem|itemtypes>>
AND items.dateaccessioned BETWEEN <<Fecha_inicio|date>> AND <<Fecha_Final|date>>
