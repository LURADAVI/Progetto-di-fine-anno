$(document).ready(function() {
    $.ajax({
        url: '../SCRIPTS/APIs/cart/getcart.php', 
        type: 'GET',                       
        dataType: 'json',   
        success: function(response) {
            if(response.status==-1){
                window.location.replace("../ASSETS/login.html");
            }
            else if(response.status==0){
                //carrello vuoto
                console.log(response.message);
            }
            else{
                //stampa dinamica dei prodotti sulla pagina
            }
        },
        error: function(xhr, status, error) {
            console.error("Errore nella chiamata:", error);
        }
    });
});