$(document).ready(function() {
    
    // 1. Apertura modal e chiamata API
    $('#pagaBtn').on('click', function() {
        getPaymentMethods();
    });

    // 2. Chiusura modal (X)
    $('#modalPagamento .btn-close').on('click', function() {
        $('#modalPagamento').fadeOut(200);
    });

    // 3. Chiusura modal (Cliccando fuori)
    $(window).on('click', function(event) {
        if ($(event.target).is('#modalPagamento')) {
            $('#modalPagamento').fadeOut(200);
        }
    });

    getCart();
});

/**
 * Recupera i metodi di pagamento dall'API
 */
function getPaymentMethods() {
    const $modal = $('#modalPagamento');
    const $container = $('#paymentList');

    $container.html('<p style="text-align:center;">Caricamento...</p>');
    $modal.css('display', 'flex').hide().fadeIn(250);

    $.ajax({
        url: '../SCRIPTS/APIs/cart/get-payment-methods.php',
        type: 'GET',
        dataType: 'json',
        success: function(response) {
            $container.empty();

            if (response.status == 1) {
                showPaymentMethods(response.message);
            } else {
                $container.html('<p>'+response.message+'</p>');
            }
        },
        error: function() {
            $container.html('<p style="color:red;">Errore di connessione all\'API.</p>');
        }
    });
}

/**
 * Mostra i bottoni e gestisce la logica di attivazione del pagamento
 */
function showPaymentMethods(data) {
    const $container = $('#paymentList');
    let metodoScelto = null;

    // Crea i bottoni per ogni metodo
    data.forEach(function(metodo) {
        $container.append(`
            <button class="method-option" data-name="${metodo.nome}">
                ${metodo.nome}
            </button>
        `);
    });

    // Aggiunge il tasto finale "Paga Ora"
    $container.append(`
        <button id="confermaPagamento" disabled>Paga Ora</button>
    `);

    // Gestione selezione metodo
    $('.method-option').on('click', function() {
        $('.method-option').removeClass('active-selection');
        $(this).addClass('active-selection');

        metodoScelto = $(this).data('name');
        
        // Attiva il bottone finale
        $('#confermaPagamento').prop('disabled', false).addClass('ready');
    });

    // Azione finale al click su Paga Ora
    $('#confermaPagamento').on('click', function() {
       changeOrderStatus();
    });
}

//carrello diventa ordine vero e proprio
function changeOrderStatus(){
    $.ajax({
        url: '../SCRIPTS/APIs/cart/confirm-order.php',
        type: 'POST',
        dataType: 'json',

        success: function(response) {
            if (response.status == -1) {
                window.location.replace("login.html");
                return;
            }

            alert(response.message);
            window.location.href = "homepage.html";
        },
        error: function() {
            console.error("errore di connessione con la api");
        }
    });
}

function getCart(){
    $.ajax({
        url: '../SCRIPTS/APIs/cart/getcart.php', 
        type: 'GET',                       
        dataType: 'json',   
        success: function(response) {
            if(response.status == -1){
                window.location.replace("login.html");
                return;
            }
            else{
                console.log(response.message);
            }
        },
        error: function(xhr, status, error) {
            console.error("Errore nella chiamata:", error);
        }
    });
}
