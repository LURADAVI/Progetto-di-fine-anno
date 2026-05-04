$(document).ready(function() {
    $.ajax({
        url: '../SCRIPTS/APIs/cart/getcart.php', 
        type: 'GET',                       
        dataType: 'json',   
        success: function(response) {
            if(response.status==0){
                window.location.replace("../ASSETS/login.html");
            }
            else{
                console.log(response.message);
            }
        },
        error: function(xhr, status, error) {
            console.error("Errore nella chiamata:", error);
        }
    });
});