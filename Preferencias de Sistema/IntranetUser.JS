// IntranetUserJS //
/* INICIO: Enlace a Manual de Catalogación en Editor MARC (Versión 2.0 - Corregido para enlace 'Cancelar') */
$(document).ready(function() {
    // 1. Define la URL de tu manual
    var manualURL = "https://usmppe-my.sharepoint.com/:b:/g/personal/sibus_usmp_pe/EaLGs1RmxAtMln3Sn8dn6LQB6Ac4olAWIQIwtQT2lGy9cw?e=YpcaLW"; 
    
    // 2. Define el texto que tendrá el enlace
    var linkText = "Manual de Ingreso"; // Usamos un texto más corto para encajar bien
    
    // 3. Crea el elemento <a> con estilo de botón
    var manualLink = $('<a>', {
        href: manualURL,
        target: '_blank', // Abrir en una nueva pestaña
        class: 'btn btn-default', // Le da el estilo de botón de Koha
        text: linkText,
        style: 'margin-right: 10px; color: #333; border: 1px solid #ccc;' // Estilos para que se vea bien
    });
    
    // 4. Inyecta el enlace ANTES del enlace "Cancelar"
    // Buscamos el enlace (<a>) que contiene el texto "Cancelar" en la barra superior.
    $('a:contains("Cancelar")').filter(function() {
        // Nos aseguramos de que el texto del enlace sea *exactamente* "Cancelar"
        return $(this).text().trim() === 'Cancelar';
    }).before(manualLink);

});
/* FIN: Enlace a Manual de Catalogación en Editor MARC (Versión 2.0) */