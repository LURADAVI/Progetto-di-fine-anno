$(document).ready(function() {

    //creazione dei dati
    const urlParams = new URLSearchParams(window.location.search);
    const prodottoId = urlParams.get('productid');

    $.ajax({
        url: "../SCRIPTS/APIs/products/product.php",
        type: "POST",
        data : {
            productid = prodottoId
        },
        dataType: "json",
        success: function(response){
            if(response.status=1){

            }
            else{
                console.error(response.message);
            }
        },
        error: function(err){

        }
    });
});