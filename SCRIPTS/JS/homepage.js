$(document).ready(function() {
    loadTopProducts();
    loadCategories();

    $("#btn-login").on("click", function(){
        $.ajax({
            url: '../SCRIPTS/APIs/userpage.php',
            dataType: 'json',
            success: function(response){
                if(response.status == 0){
                    window.location.replace("../ASSETS/login.html");
                }else{
                    window.location.replace("../ASSETS/userpage.html");
                }
            },
            error: function(xhr, status, error) {
                console.error(error);
            }
        });
    });

    $("#btn-cart").on("click",function(){
        window.location.href = "Progetto-di-fine-anno/ASSETS/cart.html";
    });

    $("#btn-search").on("click", function(){
        const q = $("#search-input").val().trim();
        if(q) window.location.href = "search.html?q=" + encodeURIComponent(q);
    });

    $("#search-input").on("keydown", function(e){
        if(e.key === "Enter") $("#btn-search").click();
    });
});

function loadCategories() {
    $.ajax({
        url: '../SCRIPTS/APIs/categories.php',
        method: 'GET',
        dataType: 'json',
        success: function(response){
            showCategories(response);
        },
        error: function(xhr, status, error) {
            console.error("errore. "+error);
        }
    });
}

function showCategories(data){
    const container = $('#categories-container');
    if (!container.length) return;

    if (!Array.isArray(data) || data.length === 0) {
        container.html('<div class="col-12 text-center text-muted">Nessuna categoria trovata.</div>');
        return;
    }

    const iconMap = {
        'elettronica': 'bi-phone',
        'casa': 'bi-house-door',
        'giochi': 'bi-controller',
        'sport': 'bi-bicycle',
        'abbigliamento': 'bi-bag',
        'accessori': 'bi-watch',
        'libri': 'bi-book',
        'giardino': 'bi-flower1',
        'beauty': 'bi-heart-pulse',
        'food': 'bi-cup-straw',
        'cibo': 'bi-cup-straw',
        'default': 'bi-grid'
    };

    function getIcon(name) {
        const lower = (name || '').toLowerCase();
        for (const key in iconMap) {
            if (key !== 'default' && lower.includes(key)) {
                return iconMap[key];
            }
        }
        return iconMap.default;
    }

    const html = data.map(function(category) {
        const icon = getIcon(category.name);
        return `
            <div class="col-6 col-md-3">
                <div class="category-card p-4 text-center border rounded" style="cursor: pointer;" onclick="filterByCategory(${category.id})">
                    <i class="bi ${icon} fs-1 text-primary"></i>
                    <h5 class="mt-3 mb-0">${category.name}</h5>
                </div>
            </div>
        `;
    }).join('');

    container.html(html);
}

function filterByCategory(id) {
    window.location.href = "search.html?category=" + id;
}

function loadTopProducts() {
    $.ajax({
        url: '../SCRIPTS/APIs/top_products.php',
        method: 'GET',
        dataType: 'json',
        success: function(response){
            console.log("Top products caricati:", response);
            showTopProducts(response);
        },
        error: function(xhr, status, error) {
            console.error("Errore nel caricamento dei prodotti più venduti:", error);
            console.error("Response:", xhr.responseText);
        }
    });
}

function showTopProducts(products){
    const container = $('.row[data-top-products="true"]');
    console.log("Container trovato:", container.length, container);
    
    if (!container.length) {
        console.error("Container non trovato!");
        return;
    }

    if (!Array.isArray(products) || products.length === 0) {
        console.warn("Nessun prodotto disponibile");
        container.html('<div class="col-12 text-center text-muted">Nessun prodotto disponibile.</div>');
        return;
    }

    const html = products.map(function(product) {
        const priceDisplay = product.discount_percent > 0 
            ? `<p class="text-muted mb-1"><del>€ ${product.price.toFixed(2)}</del></p><p class="text-primary fw-bold mb-0">€ ${product.final_price.toFixed(2)}</p>`
            : `<p class="text-primary fw-bold mb-0">€ ${product.final_price.toFixed(2)}</p>`;
        
        return `
            <div class="col">
                <div class="card product-card p-2 h-100" onclick="viewProduct(${product.id})" style="cursor: pointer;">
                    <img src="${product.image}" alt="${product.name}">
                    <div class="card-body px-1 pb-1 pt-2">
                        <h6 class="card-title mb-0 fw-semibold" title="${product.name}">${product.name.substring(0, 30)}${product.name.length > 30 ? '...' : ''}</h6>
                        ${priceDisplay}
                    </div>
                </div>
            </div>
        `;
    }).join('');

    console.log("HTML generato:", html);
    container.html(html);
}

function viewProduct(id) {
    window.location.href = "product.html?id=" + id;
}