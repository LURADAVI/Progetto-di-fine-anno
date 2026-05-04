function loadTopProducts() {
    $.ajax({
        url: '../SCRIPTS/APIs/top_products.php',
        method: 'GET',
        dataType: 'json',
        success: function(response) {
            showTopProducts(response);
        },
        error: function(xhr, status, error) {
            console.error('Errore nel caricamento prodotti top venduti: ' + error);
        }
    });
}

function showTopProducts(data) {
    const container = $('#top-products-container');
    if (!container.length) return;

    if (!Array.isArray(data) || data.length === 0) {
        container.html('<div class="col-12 text-center text-muted">Nessun prodotto disponibile.</div>');
        return;
    }

    const html = data.map(function(product) {
        const discountBadge = product.discount_percent > 0 ? 
            `<span class="badge bg-danger position-absolute top-0 end-0 m-2">-${product.discount_percent}%</span>` : '';
        
        return `
            <div class="col-md-4 col-lg-3">
                <div class="card product-card h-100 shadow-sm position-relative">
                    ${discountBadge}
                    <img src="https://via.placeholder.com/300x200?text=${encodeURIComponent(product.name)}" class="card-img-top" alt="${product.name}">
                    <div class="card-body d-flex flex-column">
                        <h5 class="card-title">${product.name}</h5>
                        <p class="card-text text-muted small">Venduti: ${product.total_sold}</p>
                        <div class="mt-auto d-flex justify-content-between align-items-center">
                            <div>
                                ${product.discount_percent > 0 ? 
                                    `<span class="price-tag text-decoration-line-through text-muted me-2">€${product.price.toFixed(2)}</span>` : 
                                    ''}
                                <span class="price-tag fw-bold">€${product.final_price.toFixed(2)}</span>
                            </div>
                            <button class="btn btn-outline-primary btn-sm"><i class="bi bi-plus-lg"></i></button>
                        </div>
                    </div>
                </div>
            </div>
        `;
    }).join('');

    container.html(html);
}

// Carica i prodotti al caricamento della pagina
$(document).ready(function() {
    loadTopProducts();
});
