SELECT
	borrowers.firstname AS 'Nombre',
    borrowers.surname AS 'Apellido',
    borrowers.cardnumber AS 'Número de Carné',
    borrowers.email AS 'Correo electrónico',
    borrowers.phone AS 'Teléfono',
    categories.description AS 'Tipo usuario',
    branches.branchname AS 'Sede',
    borrowers.B_address AS 'Facultad',
	borrowers.B_address2 AS 'Carrera',
	borrowers.B_city AS 'Nivel_estudios',
    biblio.author AS 'Autor',
    biblio.title AS 'Título',
    ExtractValue(biblio_metadata.metadata, '//datafield[@tag="245"]/subfield[@code="b"]') AS 'Subtítulo',
    ExtractValue(biblio_metadata.metadata, '//datafield[@tag="250"]/subfield[@code="a"]') AS 'Edicion',
    ExtractValue(biblio_metadata.metadata, '//datafield[@tag="650"]/subfield[@code="a"]') AS 'Término temático',
    items.barcode AS 'Código de Barras',
    items.itemcallnumber AS 'Signatura',
    branches.branchname AS 'Biblioteca',
    DATEDIFF(NOW(), issues.date_due) * 5.00 AS 'Multa Económica', -- Asumiendo que la multa es de 0.50 por día
    DATEDIFF(NOW(), issues.date_due) AS 'Días de Suspensión'
FROM 
    issues
JOIN 
    borrowers ON issues.borrowernumber = borrowers.borrowernumber
JOIN 
    items ON issues.itemnumber = items.itemnumber
JOIN 
    biblio ON items.biblionumber = biblio.biblionumber
JOIN 
    biblioitems ON items.biblionumber = biblioitems.biblionumber
JOIN 
    biblio_metadata ON biblio.biblionumber = biblio_metadata.biblionumber
JOIN
	categories ON borrowers.categorycode = categories.categorycode
JOIN 
    branches ON items.homebranch = branches.branchcode
WHERE 
    issues.returndate IS NULL
    AND issues.date_due < NOW()
AND
    homebranch = <<Biblioteca|branches>>