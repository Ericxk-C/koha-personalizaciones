SELECT 
cardnumber AS Codigo, 
surname AS Apellidos, 
firstname AS Nombres,
debarred AS Fecha_sancion, 
debarredcomment AS Comentario 
FROM borrowers 
WHERE branchcode=<<Biblioteca|branches>> AND debarred is not NULL
ORDER BY surname ASC, firstname ASC