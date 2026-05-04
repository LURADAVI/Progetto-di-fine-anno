$(document).ready(function () {

    $("#btn-signup").click(function () {

        let dati = {
            nome: $("#nome").val(),
            cognome: $("#cognome").val(),
            email: $("#email").val(),
            password: $("#password").val(),
            data_nascita: $("#data_nascita").val(),
            telefono: $("#telefono").val()
        };

        // Validazione base
        if (!dati.nome || !dati.cognome || !dati.email || !dati.password) {
            alert("Compila tutti i campi obbligatori");
            return;
        }

        $.ajax({
            url: "../SCRIPTS/APIs/signup.php",
            method: "POST",
            data: dati,

            // NON forziamo JSON per evitare crash invisibili
            dataType: "text",

            success: function (response) {
                console.log(response);
                if(response.status === 1){
                    window.location.href = "homepage.html";
                } else {
                    console.error(response.message);
                }
            },

            error: function (xhr, status, error) {
                console.error("AJAX ERROR:", error);
                console.log(xhr.responseText);
                alert("Errore nella richiesta al server");
            }
        });

    });

});