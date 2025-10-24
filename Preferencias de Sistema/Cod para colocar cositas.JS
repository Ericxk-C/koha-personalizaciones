/* JS for Koha RoomReservation Plugin // IntranetUserJS
    This JS was added automatically by installing the RoomReservation plugin
    Please do not modify */

    $(document).ready(function() {
    var buttonText = "Reserve room as patron";
    var data = $("div.patroninfo h5").html();

        if (typeof borrowernumber !== 'undefined') {
            if (data) {
                var regExp = /\(([^)]+)\)/;
                var matches = regExp.exec(data);
                var cardnumber = matches[1];

                $('<a id="bookAsButton" target="_blank" class="btn btn-default btn-sm" href="/cgi-bin/koha/plugins/run.pl?class=Koha::Plugin::Com::MarywoodUniversity::RoomReservations&method=bookas&borrowernumber=' + borrowernumber + '"><i class="fa fa-search"></i>&nbsp;' + buttonText + '</a>').insertAfter($('#addnewmessageLabel'));
            }
        }
    });

        /* End of JS for Koha RoomReservation Plugin */
// Debut ILL //
$(document).ready( function(){
    //Pour l'Intranet
    var langPref = $('html').attr('lang').substr(0, 2);
    var label;
    var description;
    if(langPref == 'fr'){
        label = 'Demandes PEB';
        description = 'Gérer vos demandes PEB';
    }else{
        label = 'ILL requests';
        description = 'Monitoring ILL requests';
    }
    $('.row .col-sm-4 dl').first().append("<dt><a href=\"/cgi-bin/koha/plugins/run.pl?class=Koha::Plugin::ILL&method=tool&manage\">" + label +"</a></dt><dd>" + description + "</dd>");
    });
        // Fin ILL //