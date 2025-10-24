SELECT
    CONCAT(p.firstname, ' ', p.surname) AS 'Staff Name',
    p.cardnumber AS 'Staff Card Number',
    a.action AS 'Action',
    a.timestamp AS 'Time',
    c.barcode AS 'Acc. Number',
    d.title AS 'Title',
    CONCAT(k.firstname, ' ', k.surname) AS 'User Name',
    k.cardnumber AS 'User ID'

FROM
    action_logs a

LEFT JOIN
    borrowers p ON (a.user = p.borrowernumber) -- Personal que realizó la acción
LEFT JOIN
    items c ON (a.info = c.itemnumber) -- Ítem involucrado en la acción
LEFT JOIN
    biblio d ON (c.biblionumber = d.biblionumber)
LEFT JOIN
    borrowers k ON (a.object = k.borrowernumber) -- Usuario involucrado en la acción (el que recibe o devuelve)

WHERE
    a.timestamp BETWEEN <<Circulation action Between (dd/mm/yyyy)|date>>
    AND <<and (dd/mm/yyyy)|date>>
AND a.module = 'CIRCULATION'
AND p.branchcode = <<Filtrar por Código de Biblioteca|branches>>