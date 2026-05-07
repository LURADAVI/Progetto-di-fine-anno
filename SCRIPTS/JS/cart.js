$(document).ready(function() {
    $.ajax({
        url: '../SCRIPTS/APIs/cart/getcart.php', 
        type: 'GET',                       
        dataType: 'json',   
        success: function(response) {
            console.log(response);
        },
        error: function(xhr, status, error) {
            console.error("Errore nella chiamata:", error);
        }
    });
});

function getProducts(prodotti){

}
