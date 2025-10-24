SELECT 
    borrowers.borrowernumber AS "ID de Usuario",
    borrowers.surname AS "Apellido",
    borrowers.firstname AS "Nombre",
    borrowers.cardnumber AS "Número de Tarjeta",
    borrowers.categorycode AS "Categoría",
    borrowers.debarredcomment AS "Suspensión"
FROM 
    borrowers
WHERE 
    borrowers.debarredcomment IS NOT NULL 
    AND borrowers.debarredcomment != ''
    AND borrowers.branchcode = <<Filtrar por Biblioteca|branches>>
    AND borrowers.categorycode = <<Filtrar por Categoría de Usuario|categorycode>>
ORDER BY 
    borrowers.surname ASC, borrowers.firstname ASC