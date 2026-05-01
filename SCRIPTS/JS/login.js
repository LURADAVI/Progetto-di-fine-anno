$(document).ready(function() {

    $("#btn-login").on("click", function() {

        const email = $("#email").val().trim();
        const password = $("#password").val().trim();

        if(email === "" || password === ""){
            console.error("Compila tutti i campi");
            return;
        }

        $.ajax({
            url: "../SCRIPTS/APIs/login.php",
            method: "POST",
            dataType: "json",
            data: {
                email: email,
                password: password
            },
            success: function(response) {
                console.log(response);

                if(response.status === 1){
                    window.location.href = "homepage.html";
                } else {
                    console.error(response.message);
                }
            },
            error: function(xhr, status, error) {
                console.error("Errore AJAX:", error);
            }
        });

    });

    $("#btn-signup").on("click", function(){
        window.location.href = "signup.html";
    });

});