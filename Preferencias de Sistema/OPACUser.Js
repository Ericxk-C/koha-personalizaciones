/* INICIO DE CÓDIGO OPACUserJS PERSONALIZADO */

// 1. MODIFICACIONES VISUALES Y DE ELEMENTOS INNECESARIOS
$('.carrouselFrame').hide(); // Oculta el carrusel principal (slider) del OPAC.
$('#login').hide(); // Oculta el contenedor de inicio de sesión por defecto (que luego se personaliza).
$('#breadcrumbs').hide(); // Oculta la barra de navegación de migas de pan (breadcrumbs).

// 2. ENLACES Y RENOMBRAMIENTO
// Reemplaza el texto y añade un enlace a YouTube en la sección de "Bibliografías"
$("#library_page span").html("<a href='https://www.youtube.com/watch?v=p3MyqaiNCPU' target='_blank'>Bibliografías</a>");

// Cambia el texto del enlace de "Ingresar a su cuenta" a "Iniciar sesión" para estandarizar.
$("a:contains('Ingresar a su cuenta')").text("Iniciar sesión");

// Elimina el menú de listas por defecto si existe.
$('#listsmenu').remove()

// 3. INYECCIÓN DE ENLACES EN EL MENÚ "MÁS BÚSQUEDAS"
// Inyecta un enlace a "Listas" (estantes públicos) después de un elemento que contiene "Bibliografía".
$("#moresearches li:contains('Bibliografía')").after("<li><a href='/cgi-bin/koha/opac-shelves.pl?op=list&public=1'>Listas</a></li>");

// Inyecta un enlace para la Reserva de Cubículos de Estudio (desde el plugin).
$("#moresearches li:contains('Bibliografía')").after("<li><a href='/booking' target='_blank'>Reserva de cubículos de estudio</a></li>");

// Agrega un enlace de "Booking" (reserva) después de "Búsqueda avanzada" (otra forma de asegurar el enlace).
$("#moresearches li:contains('Búsqueda avanzada')").after("<li><a href='/booking' target='_blank'>Booking</a></li>");

// 4. PERSONALIZACIÓN DEL LOGO INSTITUCIONAL
$('.navbar').addClass('customNavbarBg'); // Añade una clase CSS para personalizar el fondo de la barra de navegación.
$('#logo').remove(); // Elimina el logo de Koha por defecto.
// Añade el logo institucional (SIBUS-USMP) al principio de la barra de navegación.
$('#cart-list-nav').prepend('<li class="nav-item">'+
    '<a class="nav-link" role="button" href="/cgi-bin/koha/opac-main.pl">\n' +
    '    <img src="/opac-tmpl/bootstrap/images/graficas/Isologo-SIBUS-USMP.png" alt="logo_header_principal" style="width:200px;"> </a>'+
'</li>');

// 5. RENOMBRAMIENTO EN LA TABLA DE RESULTADOS
// Cambia el encabezado de la tabla de resultados de "Signatura topográfica" a "Clasificación".
$("th:contains('Signatura topográfica')").text("Clasificación");


// 6. GENERACIÓN DINÁMICA DE FILTROS POR TIPO DE DOCUMENTO
// El código genera un menú desplegable (select) para filtrar los resultados por tipo de material.
const filtroDocumentos = document.getElementById('filtroDocumentos');
const selectElement = document.createElement('select');
selectElement.setAttribute('name', 'limit');
selectElement.setAttribute('id', 'limitfiler'); 

const opciones = [
    'Libro',
    'Folleto',
    'Libro de referencia',
    'Tesis Profesional',
    'Trabajo de investigación'
];

opciones.forEach(opcion => {
    const optionElement = document.createElement('option');
    optionElement.setAttribute('value', opcion);
    optionElement.textContent = opcion;
    selectElement.appendChild(optionElement);
});

// Inserta el filtro <select> en el contenedor HTML con ID 'filtroDocumentos'.
if (filtroDocumentos) {
    filtroDocumentos.appendChild(selectElement);
}


// 7. GESTIÓN DE PLUGIN PRÉSTAMO INTERBIBLIOTECARIO (ILL) EN OPAC
$(document).ready( function(){
    // Detecta el idioma del OPAC para mostrar el texto adecuado.
    var langPref = $('html').attr('lang').substr(0, 2);
    var label;
    if(langPref == 'fr'){
        label = 'Mes PEB'; // Texto en francés
    }else{
        label = 'Your ILL'; // Texto en inglés (se asume inglés si no es francés)
    }
    // Añade el enlace "Your ILL" al menú de usuario (visible cuando el patrono inicia sesión).
    $('#usermenu ul').append("<li><a href=\"/plugin/Koha/Plugin/ILL/opac-ill.pl\">" + label +"</a></li>");
});

/* FIN DE CÓDIGO OPACUserJS PERSONALIZADO */