$(document).ready(function() {
    
    // Nasconde il bottone di pagamento inizialmente
    $('#pagaBtn').hide();
    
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
 * Mostra una select e gestisce la logica di attivazione del pagamento
 */
function showPaymentMethods(data) {
    const $container = $('#paymentList');
    let metodoScelto = null;

    // Crea la select
    let selectHTML = `
        <select id="metodoSelect" class="form-control mb-3">
            <option value="">Seleziona un metodo di pagamento</option>
    `;

    data.forEach(function(metodo) {
        selectHTML += `<option value="${metodo.id}" data-name="${metodo.nome}">${metodo.descriz}</option>`;
    });

    selectHTML += `</select>`;
    $container.append(selectHTML);

    // Contenitore per il form della carta
    $container.append(`<div id="cardFormContainer"></div>`);

    // Aggiunge il tasto finale "Paga Ora"
    $container.append(`
        <button id="confermaPagamento" disabled class="btn btn-success w-100 mt-3">Paga Ora</button>
    `);

    // Gestione cambio metodo di pagamento
    $('#metodoSelect').on('change', function() {
        const selectedId = $(this).val();
        const selectedMetodo = data.find(m => m.id == selectedId);

        if (selectedId && selectedMetodo) {
            metodoScelto = {
                id: selectedId,
                nome: selectedMetodo.nome
            };

            if (selectedId != 0) {
                // Mostra il form della carta
                $('#cardFormContainer').html(`
                    <div class="mt-3">
                        <h6>Inserisci i dati della carta</h6>
                        <input type="text" id="cardNumber" class="form-control mb-2" placeholder="Numero carta" maxlength="16">
                        <input type="text" id="cardHolder" class="form-control mb-2" placeholder="Intestatario">
                        <div class="row">
                            <div class="col-6">
                                <input type="text" id="cardExpiry" class="form-control mb-2" placeholder="MM/YY">
                            </div>
                            <div class="col-6">
                                <input type="text" id="cardCVV" class="form-control mb-2" placeholder="CVV" maxlength="3">
                            </div>
                        </div>
                    </div>
                `);
                $('#confermaPagamento').prop('disabled', false);
            } else {
                $('#cardFormContainer').html('');
                $('#confermaPagamento').prop('disabled', false);
            }
        } else {
            metodoScelto = null;
            $('#cardFormContainer').html('');
            $('#confermaPagamento').prop('disabled', true);
        }
    });

    // Azione finale al click su Paga Ora
    $('#confermaPagamento').on('click', function() {
        if (metodoScelto) {
            changeOrderStatus(metodoScelto);
        } else {
            alert('Seleziona un metodo di pagamento');
        }
    });
}

//carrello diventa ordine vero e proprio
function changeOrderStatus(metodoScelto){
    let paymentData = {
        metodo_id: metodoScelto.id,
        metodo_nome: metodoScelto.nome
    };

    // Se il metodo non è 0, aggiungi i dati della carta
    if (metodoScelto.id != 0) {
        const cardNumber = $('#cardNumber').val();
        const cardHolder = $('#cardHolder').val();
        const cardExpiry = $('#cardExpiry').val();
        const cardCVV = $('#cardCVV').val();

        if (!cardNumber || !cardHolder || !cardExpiry || !cardCVV) {
            alert('Completa tutti i campi della carta');
            return;
        }

        paymentData.card_number = cardNumber;
        paymentData.card_holder = cardHolder;
        paymentData.card_expiry = cardExpiry;
        paymentData.card_cvv = cardCVV;
    }

    $.ajax({
        url: '../SCRIPTS/APIs/cart/confirm-order.php',
        type: 'POST',
        dataType: 'json',
        data: paymentData,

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
        success: function(response){
            console.log(response);
            if(response.status == -1){
                //user non loggato
                window.location.replace("login.html");
                return;
            }
            //nessun prodotto nel carrello
            else if(response.status == 0){
                $('#cartItems').html('<p class="text-muted">Il carrello è vuoto.</p><button id="goBuyBtn" class="btn btn-primary mt-3">Vai alla pagina di ricerca</button>');
                $('#pagaBtn').hide();
                $('#goBuyBtn').on('click', function() {
                    window.location.href = "search.html";
                });
                return;
            }
            else{
                // Mostra i prodotti del carrello
                displayCartItems(response.message);

                //mostra indirizzi dell'utente
                getUserAddresses();
                // Mostra il bottone di pagamento
                $('#pagaBtn').show();
            }
        },
        error: function(xhr, status, error) {
            console.error("Errore nella chiamata:", error);
        }
    });
}

function getUserAddresses(){
    $.ajax({
        url: '../SCRIPTS/APIs/cart/get_addresses.php', 
        type: 'GET',
        dataType: 'json',
        success: function(response) {
            if(response.status == -1){
                //user non loggato
                window.location.replace("login.html");
                return;
            }  
            else if(response.status == 0){
                $('#addressList').html('<p class="text-muted
">Nessun indirizzo trovato. Aggiungi un indirizzo nelle impostazioni del profilo.</p>');
                return;
            } 
            else{
                let html = '<ul class="list-group">';
                response.message.forEach(function(address) {
                    html += `
                        <li class="list-group
-item">
                            ${address.street_name} ${address.house_number}, ${address.city} (${address.postal_code})
                        </li>
                    `;
                }
                );
                html += '</ul>';
                $('#addressList').html(html);
            }
        },
        error: function(xhr, status, error) {
            console.error("Errore nella chiamata:", error);
        }
    });
}

function displayCartItems(items) {
    const $container = $('#cartItems');
    $container.empty();

    if (!items || items.length === 0) {
        $container.html('<p class="text-muted">Il carrello è vuoto.</p>');
        $('#pagaBtn').hide();
        return;
    }

    let html = '<div class="list-group">';
    items.forEach(function(item) {
        html += `
            <div class="list-group-item d-flex justify-content-between align-items-center">
                <div>
                    <h6 class="mb-1">${item.name}</h6>
                    <small class="text-muted">Quantità: ${item.quantity}</small>
                </div>
                <span class="badge bg-primary rounded-pill">€${item.price}</span>
            </div>
        `;
    });
    html += '</div>';

    $container.html(html);
}
