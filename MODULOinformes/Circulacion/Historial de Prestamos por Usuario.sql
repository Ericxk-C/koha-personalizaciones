SELECT 
statistics.datetime AS 'Fecha de Prestamo',
borrowers.surname AS Apellidos,
borrowers.firstname AS Nombres, 
borrowers.cardnumber AS Codigo,
borrowers.categorycode AS Tipo_Usuario,
borrowers.B_address AS Facultad,
borrowers.B_address2 AS Carrera,
borrowers.B_city AS Nivel_estudios,
items.itype AS Tipo_item,
items.barcode AS Codigo_barras,
biblio.title AS Titulo,
biblio.author AS Autor,
items.itemcallnumber AS Clasificacion,
items.location AS Locacion
FROM borrowers 
LEFT JOIN statistics ON (statistics.borrowernumber=borrowers.borrowernumber) 
LEFT JOIN items ON (items.itemnumber = statistics.itemnumber) 
LEFT JOIN biblio ON (biblio.biblionumber = items.biblionumber) 
WHERE statistics.type='issue' 
AND date(statistics.datetime) 
BETWEEN <<Fecha de inicio|date>> 
AND <<Fecha de fin|date>> 
AND statistics.branch= <<Biblioteca|branches>>
AND borrowers.categorycode = <<Tipo de Usuario|categorycode>>
ORDER BY borrowers.surname ASC