$(document).ready(function() {
    // Chiamata AJAX per i prodotti
    $.ajax({
        url: '../SCRIPTS/APIs/cart/getcart.php', 
        type: 'GET',                    
        dataType: 'json',   
        success: function(response) {
            console.log(response);
            // Se la risposta contiene prodotti, potresti chiamare getProducts(response)
        },
        error: function(xhr, status, error) {
            console.error("Errore nella chiamata:", error);
        }
    });

    // Inizializziamo la gestione del pagamento
    getPaymentMethods();
});

function getProducts(prodotti){
    // Logica per stampare i prodotti a video
}

function getPaymentMethods(){
    const $modal = $('#modalPagamento');
    const $pagaBtn = $('#pagaBtn');
    const $closeBtn = $('#closeModal');
    const $methods = $('.method-option');

    // 1. Apri modal al click sul bottone Paga
    $pagaBtn.on('click', function() {
        $modal.css('display', 'flex').hide().fadeIn(300);
    });

    // 2. Chiudi modal al click sulla X
    $closeBtn.on('click', function() {
        $modal.fadeOut(300);
    });

    // 3. Chiudi modal se si clicca fuori dal contenuto (sull'overlay)
    $(window).on('click', function(event) {
        if ($(event.target).is($modal)) {
            $modal.fadeOut(300);
        }
    });

    // 4. Gestione della selezione del metodo
    $methods.on('click', function() {
        const metodoSelezionato = $(this).data('metodo');
        
        console.log("Metodo scelto:", metodoSelezionato);
        alert("Hai selezionato: " + metodoSelezionato);

        // Qui puoi aggiungere logiche future, come reindirizzamenti 
        // o l'apertura di form specifici per la carta
        $modal.fadeOut(300);
    });
}