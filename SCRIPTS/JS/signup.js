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

        // Nasconde eventuali errori precedenti
        $("#signup-error-banner").addClass("d-none").text("");

        $.ajax({
            url: "../SCRIPTS/APIs/signup.php",
            method: "POST",
            data: dati,
            dataType: "json",

            success: function (response) {
                if (response.success === 1) {
                    window.location.href = "../ASSETS/homepage.html";
                }
                else {
                    console.error(response.message);
                    $("#signup-error-banner")
                        .text(response.message)
                        .removeClass("d-none");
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