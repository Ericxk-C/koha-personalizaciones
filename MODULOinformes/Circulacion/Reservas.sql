select
concat(br.surname, ' ', br.firstname) AS Apellidos_nombres,
br.cardnumber AS Codigo_estudiante,
br.email AS Correo_electronico, 
categories.description AS Tipo_usuario,
branches.branchname AS Sede,
br.B_address AS Facultad,
br.B_address2 AS Carrera,
br.B_city AS Nivel_estudios,
b.author AS Autor,
b.title AS Titulo, 
ExtractValue(biblio_metadata.metadata, '//datafield[@tag="245"]/subfield[@code="b"]') AS Subtitulo,
ExtractValue(biblio_metadata.metadata, '//datafield[@tag="250"]/subfield[@code="a"]') AS Edicion,
ExtractValue(biblio_metadata.metadata, '//datafield[@tag="650"]/subfield[@code="a"]') AS Termino_tematico,
ExtractValue(biblio_metadata.metadata, '//datafield[@tag="700"]/subfield[@code="a"]') AS Autor_personal_secundario,
ExtractValue(biblio_metadata.metadata, '//datafield[@tag="710"]/subfield[@code="a"]') AS Autor_institucional_secundario,
i.barcode AS Codigo_barras

from reserves r
left join biblio b on r.biblionumber = b.biblionumber
left join items i on r.biblionumber = i.biblionumber
left join borrowers br on r.borrowernumber = br.borrowernumber
left JOIN categories ON br.categorycode = categories.categorycode
left JOIN branches ON br.branchcode = branches.branchcode
left JOIN biblio_metadata ON b.biblionumber = biblio_metadata.biblionumber
WHERE i.homebranch=<<Biblioteca|branches>>
AND br.categorycode = <<Tipo de Usuario|categorycode>> 
AND i.itype = <<Tipo de ítem|itemtypes>>
AND r.reservedate >= <<Fecha de inicio|date>>
AND r.reservedate <= <<Fecha de fin|date>>