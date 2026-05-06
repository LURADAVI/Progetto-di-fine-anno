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

function loadCart() {
    let cart = JSON.parse(localStorage.getItem('cart')) || [];
    let cartHtml = '';
    cart.forEach(item => {
        cartHtml += `<p>Variant ID: ${item.id_variant}, Quantity: ${item.quantity}</p>`;
    });
    $('#cart-items').html(cartHtml);
}

function checkout() {
    let cart = JSON.parse(localStorage.getItem('cart')) || [];
    if (cart.length === 0) {
        alert('Carrello vuoto');
        return;
    }
    $.ajax({
        url: '../SCRIPTS/APIs/create_order.php',
        type: 'POST',
        data: { cart: JSON.stringify(cart) },
        dataType: 'json',
        success: function(response) {
            if (response.status == 1) {
                alert('Ordine creato con successo');
                localStorage.removeItem('cart');
                loadCart();
            } else {
                alert('Errore: ' + response.message);
            }
        },
        error: function(xhr, status, error) {
            console.error("Errore nel checkout:", error);
        }
    });

};
