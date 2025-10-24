SELECT 
    borrowers.surname AS Apellidos, 
    borrowers.firstname AS Nombres, 
    borrowers.cardnumber AS Codigo_estudiante,
    borrowers.email AS Correo_electronico, 
    borrowers.phone AS Telefono,
    branches.branchname AS Sede,
    borrowers.B_address AS Facultad,
    borrowers.B_address2 AS Carrera,
    borrowers.B_city AS Nivel_estudios,
    categories.description AS Tipo_usuario
FROM borrowers 
LEFT JOIN branches ON borrowers.branchcode = branches.branchcode
LEFT JOIN categories ON borrowers.categorycode = categories.categorycode
WHERE borrowers.branchcode = <<Filtrar por Biblioteca|branches>> 
AND borrowers.categorycode = <<Filtrar por Categoría de Usuario|categorycode>>