SELECT 
    concat(br.surname, ' ', br.firstname) AS Apellidos_nombres,
    br.cardnumber AS Codigo_estudiante,
	br.email AS Correo_electronico,
    categories.description AS Tipo_usuario,
    branches.branchname AS Sede,
    br.B_address AS Facultad,
	br.B_address2 AS Carrera,
	br.B_city AS Nivel_estudios,
    ExtractValue(biblio_metadata.metadata, '//datafield[@tag="100"]/subfield[@code="a"]') AS Autor,
    ExtractValue(biblio_metadata.metadata, '//datafield[@tag="245"]/subfield[@code="b"]') AS Subtitulo,
	ExtractValue(biblio_metadata.metadata, '//datafield[@tag="250"]/subfield[@code="a"]') AS Edicion,
	ExtractValue(biblio_metadata.metadata, '//datafield[@tag="650"]/subfield[@code="a"]') AS Termino_tematico,
	ExtractValue(biblio_metadata.metadata, '//datafield[@tag="700"]/subfield[@code="a"]') AS Autor_personal_secundario,
	ExtractValue(biblio_metadata.metadata, '//datafield[@tag="710"]/subfield[@code="a"]') AS Autor_institucional_secundario,
    b.title AS Titulo,
    i.barcode AS Codigo_barras,
    itemtypes.description AS Tipo_item,
    branches.branchname AS Biblioteca,
    s.datetime AS Fecha_devolucion
FROM 
    statistics s
JOIN 
    items i ON s.itemnumber = i.itemnumber
JOIN 
    biblio b ON i.biblionumber = b.biblionumber
JOIN 
    borrowers br ON s.borrowernumber = br.borrowernumber
JOIN 
    itemtypes ON i.itype = itemtypes.itemtype
JOIN 
    branches ON i.homebranch = branches.branchcode
JOIN 
    biblio_metadata ON b.biblionumber = biblio_metadata.biblionumber
JOIN
	categories ON br.categorycode = categories.categorycode

WHERE 
    s.type = 'return'
    AND i.homebranch = <<Biblioteca|branches>>
    AND i.itype = <<Tipo de ítem|itemtypes>>
    AND br.categorycode = <<Tipo de Usuario|categorycode>>
    AND s.datetime >= <<Fecha de inicio|date>>
    AND s.datetime <= <<Fecha de fin|date>>
ORDER BY 
    Fecha_devolucion