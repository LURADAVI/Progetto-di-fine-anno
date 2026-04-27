$(document).ready(function () {

    $("#sendBtn").click(function () {

        // Raccolta dati
        let dati = {
            nome: $("#nome").val(),
            cognome: $("#cognome").val(),
            email: $("#email").val(),
            password: $("#password").val(),
            data_nascita: $("#data_nascita").val(),
            telefono: $("#telefono").val()
        };

        // Controllo base (opzionale)
        if (!dati.nome || !dati.cognome || !dati.email || !dati.password) {
            alert("Compila tutti i campi obbligatori");
            return;
        }

        // Chiamata AJAX
        $.ajax({
            url: "../SCRIPTS7APIs/signup.php",
            method: "POST",
            data: dati,
            dataType: "json",

            success: function (response) {
               console.log(response);
            },

            error: function (xhr, status, error) {
                console.error(error);
                alert("Errore nella richiesta al server");
            }
        });

    });

});