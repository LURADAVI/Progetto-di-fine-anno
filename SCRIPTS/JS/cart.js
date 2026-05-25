let selectedAddressId = null;
let selectedPaymentMethodId = null;

$(document).ready(function() {
    $('#pagaBtn').hide();
    $('#pagaBtn').prop('disabled', true);

    $('#pagaBtn').on('click', function() {
        if (!selectedAddressId) {
            alert('Seleziona un indirizzo di consegna prima di procedere al pagamento.');
            return;
        }

        if (!selectedPaymentMethodId) {
            alert('Seleziona un metodo di pagamento prima di procedere al pagamento.');
            return;
        }

        changeOrderStatus();
    });

    getCart();
});

function getPaymentMethods() {
    const $container = $('#paymentSelectContainer');

    $container.html('<p class="text-muted">Caricamento metodi di pagamento...</p>');
    $('#paymentDetailsContainer').empty();
    selectedPaymentMethodId = null;
    updatePayButtonState();

    $.ajax({
        url: '../SCRIPTS/APIs/cart/get-payment-methods.php',
        type: 'GET',
        dataType: 'json',
        success: function(response) {
            if (response.status == -1) {
                showLoginPrompt();
                return;
            }

            if (response.status == 0) {
                $container.html('<p class="text-muted">' + response.message + '</p>');
                $('#pagaBtn').hide();
                return;
            }

            renderPaymentSelect(response.message);
        },
        error: function() {
            $container.html('<p class="text-danger">Errore di connessione all\'API.</p>');
            $('#pagaBtn').hide();
        }
    });
}

function renderPaymentSelect(methods) {
    const $container = $('#paymentSelectContainer');
    let selectHTML = `
        <label for="paymentMethodSelect" class="form-label text-start d-block">Metodo di pagamento</label>
        <select id="paymentMethodSelect" class="form-control mb-3">
            <option value="">Seleziona un metodo di pagamento</option>
    `;

    methods.forEach(function(method) {
        const label = method.descriz || method.nome || method.name || 'Metodo di pagamento';
        selectHTML += `<option value="${method.id}" data-name="${method.nome || method.name || label}">${label}</option>`;
    });

    selectHTML += `</select>`;
    $container.html(selectHTML);

    $('#paymentMethodSelect').on('change', function() {
        selectedPaymentMethodId = $(this).val() || null;
        $('#paymentDetailsContainer').empty();

        if (selectedPaymentMethodId && selectedPaymentMethodId != 0) {
            renderCardForm();
        }

        updatePayButtonState();
    });
}

function renderCardForm() {
    $('#paymentDetailsContainer').html(`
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
}

function updatePayButtonState() {
    const enabled = Boolean(selectedAddressId && selectedPaymentMethodId);
    $('#pagaBtn').prop('disabled', !enabled);

    if ($('#paymentSelectContainer').children().length > 0 || $('#addressSelectContainer').children().length > 0) {
        $('#pagaBtn').show();
    }
}

function showLoginPrompt() {
    clearCheckoutSection();

    $('#cartItems').html(`
        <p class="text-muted">Devi accedere per vedere il tuo carrello.</p>
        <button id="goLoginBtn" class="btn btn-primary mt-3">Vai alla pagina di login</button>
    `);

    $('#pagaBtn').hide();

    $('#goLoginBtn').on('click', function() {
        window.location.href = "login.html";
    });
}

function showEmptyCart() {
    clearCheckoutSection();

    $('#cartItems').html(`
        <p class="text-muted">Il carrello è vuoto.</p>
        <button id="goBuyBtn" class="btn btn-primary mt-3">Vai alla pagina di ricerca</button>
    `);

    $('#pagaBtn').hide();

    $('#goBuyBtn').on('click', function() {
        window.location.href = "search.html";
    });
}

function showCartWithProducts(items) {
    displayCartItems(items);

    clearCheckoutSection();
    getUserAddresses();
    getPaymentMethods();

    $('#pagaBtn').show();
    $('#pagaBtn').prop('disabled', true);
}

function clearCheckoutSection() {
    selectedAddressId = null;
    selectedPaymentMethodId = null;

    $('#addressSelectContainer').empty();
    $('#paymentSelectContainer').empty();
    $('#paymentDetailsContainer').empty();

    updatePayButtonState();
}

function getCart(){
    $.ajax({
        url: '../SCRIPTS/APIs/cart/getcart.php', 
        type: 'GET',                       
        dataType: 'json',   
        success: function(response){
            console.log(response);
            if(response.status == -1){
                showLoginPrompt();
                return;
            }
            else if(response.status == 0){
                showEmptyCart();
                return;
            }
            else{
                showCartWithProducts(response.message);
            }
        },
        error: function(xhr, status, error) {
            console.error("Errore nella chiamata:", error);
        }
    });
}

function getUserAddresses(){
    return $.Deferred(function(defer) {
        $('#addressSelectContainer').html('<p class="text-muted">Caricamento indirizzi...</p>');

        $.ajax({
            url: '../SCRIPTS/APIs/cart/get_addresses.php', 
            type: 'GET',
            dataType: 'json',
            success: function(response) {
                if(response.status == -1){
                    showLoginPrompt();
                    defer.resolve(false);
                    return;
                } else if(response.status == 0){
                    $('#addressSelectContainer').html('<p class="text-muted">Nessun indirizzo trovato. Aggiungi un indirizzo nelle impostazioni del profilo.</p>');
                    $('#pagaBtn').hide();
                    defer.resolve(false);
                    return;
                } else {
                    renderAddressSelect(response.message);
                    defer.resolve(true);
                    return;
                }
            },
            error: function(xhr, status, error) {
                console.error("Errore nella chiamata:", error);
                $('#addressSelectContainer').html('<p class="text-danger">Errore nel recupero degli indirizzi.</p>');
                $('#pagaBtn').hide();
                defer.resolve(false);
            }
        });
    }).promise();
}

function renderAddressSelect(addresses) {
    selectedAddressId = null;

    let selectHTML = `
        <label for="addressSelect" class="form-label text-start d-block">Indirizzo di consegna</label>
        <select id="addressSelect" class="form-control mb-3">
            <option value="">Seleziona un indirizzo</option>
    `;

    addresses.forEach(function(address) {
        selectHTML += `<option value="${address.id}">${address.street_name} ${address.house_number}, ${address.city} (${address.postal_code})</option>`;
    });

    selectHTML += `</select>`;
    $('#addressSelectContainer').html(selectHTML);

    $('#addressSelect').on('change', function() {
        selectedAddressId = $(this).val() || null;
        updatePayButtonState();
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
        const itemName = item.name || item.nome || 'Prodotto';
        html += `
            <div class="list-group-item d-flex justify-content-between align-items-center">
                <div>
                    <h6 class="mb-1">${itemName}</h6>
                    <small class="text-muted">Quantità: ${item.quantity}</small>
                </div>
                <span class="badge bg-primary rounded-pill">€${item.price}</span>
            </div>
        `;
    });
    html += '</div>';

    $container.html(html);
}

function changeOrderStatus(){
    const selectedMethod = $('#paymentMethodSelect option:selected');
    const metodoId = selectedPaymentMethodId;
    const metodoNome = selectedMethod.data('name') || selectedMethod.text() || '';

    let paymentData = {
        metodo_id: metodoId,
        metodo_nome: metodoNome,
        address_id: selectedAddressId
    };

    if (metodoId != 0) {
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
