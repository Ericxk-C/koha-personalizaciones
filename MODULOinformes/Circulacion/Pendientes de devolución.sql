SELECT 
    borrowers.surname AS Apellidos, 
    borrowers.firstname AS Nombres, 
    borrowers.cardnumber AS Codigo_estudiante,
    borrowers.email AS Correo_electronico, 
    borrowers.phone AS Telefono,
    categories.description AS Tipo_usuario,
    branches.branchname AS Sede,
    borrowers.B_address AS Facultad,
    borrowers.B_address2 AS Carrera,
    borrowers.B_city AS Nivel_estudios,
    biblio.author AS Autor,    
    biblio.title AS Titulo,
    ExtractValue(biblio_metadata.metadata, '//datafield[@tag="245"]/subfield[@code="b"]') AS Subtitulo,    
    ExtractValue(biblio_metadata.metadata, '//datafield[@tag="250"]/subfield[@code="a"]') AS Edicion,
    ExtractValue(biblio_metadata.metadata, '//datafield[@tag="700"]/subfield[@code="a"]') AS Autor_personal_secundario,
    ExtractValue(biblio_metadata.metadata, '//datafield[@tag="710"]/subfield[@code="a"]') AS Autor_institucional_secundario,  
    items.itemcallnumber AS Signatura_topografica, 
    items.barcode AS Codigo_barras,
    itemtypes.description AS Tipo_material,
    issues.issuedate AS Fecha_prestamo,
    issues.date_due AS Fecha_vencimiento
FROM borrowers 
LEFT JOIN issues ON borrowers.borrowernumber = issues.borrowernumber 
LEFT JOIN items ON issues.itemnumber = items.itemnumber 
LEFT JOIN biblio ON items.biblionumber = biblio.biblionumber
LEFT JOIN biblio_metadata ON biblio.biblionumber = biblio_metadata.biblionumber
LEFT JOIN categories ON borrowers.categorycode = categories.categorycode
LEFT JOIN branches ON borrowers.branchcode = branches.branchcode
LEFT JOIN itemtypes ON items.itype = itemtypes.itemtype
WHERE issues.date_due >= CURDATE()
AND issues.returndate IS NULL
AND issues.branchcode = <<Issuing branch|branches>>
AND items.itype = <<Item type|itemtypes>>
