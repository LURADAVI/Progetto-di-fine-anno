let selectedAttributes = {};  // { attributeName: value }
let variants = [];
let currentVariant = null;

$(document).ready(function () {

    const urlParams  = new URLSearchParams(window.location.search);
    const prodottoId = urlParams.get('productid');

    if (!prodottoId) {
        showNotFound();
        return;
    }

    // Carica info prodotto
    $.ajax({
        url: '../SCRIPTS/APIs/products/product.php',
        type: 'GET',
        data: { productid: prodottoId },
        dataType: 'json',
        success: function (response) {
            if (response.status === 1) {
                setProduct(response.product, response.attributes);
                // Usa le varianti dalla risposta di product.php
                if (response.variants && response.variants.length > 0) {
                    variants = response.variants;
                    buildVariantSelectors(variants);
                }
            } else {
                showNotFound();
            }
        },
        error: function () { showNotFound(); }
    });

    // Carica categorie navbar
    loadCategories();

    // Searchbar
    $('#btn-search').on('click', function () {
        const q = $('#search-input').val().trim();
        if (q) window.location.href = 'search.html?q=' + encodeURIComponent(q);
    });
    $('#search-input').on('keydown', function (e) {
        if (e.key === 'Enter') $('#btn-search').click();
    });

    // Login
    $('#btn-login').on('click', function () {
        $.ajax({
            url: '../SCRIPTS/APIs/userpage.php',
            dataType: 'json',
            success: function (response) {
                window.location.replace(response.status == 0
                    ? '../ASSETS/login.html'
                    : '../ASSETS/userpage.html');
            }
        });
    });

    // Quantità
    $('#qty-minus').on('click', function () {
        const val = parseInt($('#qty-input').val());
        if (val > 1) $('#qty-input').val(val - 1);
    });
    $('#qty-plus').on('click', function () {
        const val = parseInt($('#qty-input').val());
        const max = currentVariant ? currentVariant.stock : 99;
        if (val < max) $('#qty-input').val(val + 1);
    });

    // Aggiungi al carrello
    $('#btn-add-cart').on('click', function () {
        // Verifica che una variante sia selezionata
        if (!currentVariant) {
            alert('Selezionare una variante');
            return;
        }

        // Verifica login
        $.ajax({
            url: '../SCRIPTS/APIs/is_logged.php',
            type: 'GET',
            dataType: 'json',
            success: function (response) {
                if (response.status === 0) {
                    // Non loggato, reindirizza al login
                    window.location.href = '../ASSETS/login.html';
                } else {
                    // Loggato, aggiungi al carrello
                    addToCart();
                }
            },
            error: function () {
                alert('Errore nella verifica del login');
            }
        });
    });
});

function addToCart() {
    console.log("premuto aggiungi al carrello");
    if (!currentVariant) {
        console.error('Nessuna variante selezionata');
        return;
    }

    const quantity = parseInt($('#qty-input').val());
    const urlParams = new URLSearchParams(window.location.search);
    const productId = urlParams.get('productid');

    const data = {
        variant_id: currentVariant.id,
        quantity: quantity
    };

    console.log('Dati inviati:', data);

    $.ajax({
        url: '../SCRIPTS/APIs/cart/add-product.php',
        type: 'POST',
        contentType: 'application/json',
        data: JSON.stringify(data),
        dataType: 'json',
        success: function (response) {
            console.log('Risposta ricevuta:', response);
            if (response.status === 1) {
                // Successo
                showCartNotification('Prodotto aggiunto al carrello!');
                $('#qty-input').val(1); // Reset quantità
            } else if (response.status === 0) {
                // Non loggato
                window.location.href = '../ASSETS/login.html';
            } else {
                // Errore
                alert('Errore: ' + response.message);
            }
        },
        error: function (xhr, status, error) {
            console.error('Errore AJAX:', error);
            console.error('XHR:', xhr);
            console.error('Response Text:', xhr.responseText);
            alert('Errore nella richiesta: ' + error);
        }
    });
}

function showCartNotification(message) {
    // Crea un toast notification
    const toast = `
        <div class="toast-container position-fixed bottom-0 end-0 p-3">
            <div class="toast show" role="alert">
                <div class="toast-header bg-success text-white">
                    <i class="bi bi-cart-check me-2"></i>
                    <strong class="me-auto">Carrello</strong>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="toast"></button>
                </div>
                <div class="toast-body">
                    ${message}
                </div>
            </div>
        </div>
    `;
    
    $('body').append(toast);
    
    // Rimuovi il toast dopo 3 secondi
    setTimeout(function () {
        $('.toast-container').remove();
    }, 3000);
}

function setProduct(product, attributes) {
    $('#product-title').text(product.title);
    $('#product-brand').text(product.brand);
    $('#product-seller').text(product.seller);
    $('#product-description').text(product.description || 'Nessuna descrizione disponibile.');

    // Attributi comuni (materiale, peso, ecc.)
    const attrContainer = $('#product-attributes');
    attrContainer.empty();
    attributes.forEach(function (a) {
        attrContainer.append(`
            <span class="attr-badge">${a.attribute}: ${a.value}</span>
        `);
    });

    $('#loading').addClass('d-none');
    $('#product-container').removeClass('d-none');
}

function loadVariants(productId) {
    $.ajax({
        url: '../SCRIPTS/APIs/products/variants.php',
        type: 'GET',
        data: { productid: productId },
        dataType: 'json',
        success: function (response) {
            if (response.status === 1) {
                variants = response.variants;
                buildVariantSelectors(variants);
                loadImages(productId);
            }
        },
        error: function () {
            console.error('Errore caricamento varianti');
        }
    });
}

function buildVariantSelectors(variants) {
    // Raccogli tutti gli attributi unici per tipo
    const attributeMap = {}; // { attributeName: Set(values) }

    variants.forEach(function (v) {
        v.attributes.forEach(function (a) {
            if (!attributeMap[a.attribute]) {
                attributeMap[a.attribute] = new Set();
            }
            attributeMap[a.attribute].add(a.value);
        });
    });

    const container = $('#variant-selectors');
    container.empty();

    Object.keys(attributeMap).forEach(function (attrName) {
        const values = Array.from(attributeMap[attrName]);

        let buttonsHtml = values.map(function (val) {
            return `<button class="variant-btn" data-attr="${attrName}" data-value="${val}">${val}</button>`;
        }).join('');

        container.append(`
            <div class="mb-3">
                <h6 class="fw-semibold mb-2">${attrName}</h6>
                <div class="d-flex flex-wrap gap-2">${buttonsHtml}</div>
            </div>
        `);
    });

    // Click sui bottoni variante
    container.on('click', '.variant-btn', function () {
        const attr  = $(this).data('attr');
        const value = $(this).data('value');

        // Deseleziona altri bottoni dello stesso attributo
        $(`.variant-btn[data-attr="${attr}"]`).removeClass('selected');
        $(this).addClass('selected');

        selectedAttributes[attr] = value;

        updateVariantSelection();
    });
}

function updateVariantSelection() {
    // Trova la variante che corrisponde agli attributi selezionati
    currentVariant = null;

    variants.forEach(function (v) {
        const variantAttrs = {};
        v.attributes.forEach(function (a) {
            variantAttrs[a.attribute] = a.value;
        });

        // Controlla se tutti gli attributi selezionati corrispondono
        let match = true;
        Object.keys(selectedAttributes).forEach(function (key) {
            if (variantAttrs[key] !== selectedAttributes[key]) match = false;
        });

        // Controlla che tutti gli attributi della variante siano selezionati
        const totalAttrs = Object.keys(variantAttrs).length;
        const selectedCount = Object.keys(selectedAttributes).length;

        if (match && selectedCount === totalAttrs) {
            currentVariant = v;
        }
    });

    updatePrice();
    updateStock();
    updateImages();
}

function updatePrice() {
    if (!currentVariant) {
        $('#price-main').text('—');
        $('#price-original').addClass('d-none');
        $('#price-discount').addClass('d-none');
        $('#btn-add-cart').prop('disabled', true);
        return;
    }

    const price    = parseFloat(currentVariant.price);
    const discount = parseFloat(currentVariant.discount || 0);

    if (discount > 0) {
        const original = (price / (1 - discount / 100)).toFixed(2);
        $('#price-main').text(`€ ${price.toFixed(2)}`);
        $('#price-original').text(`€ ${original}`).removeClass('d-none');
        $('#price-discount').text(`-${discount}%`).removeClass('d-none');
    } else {
        $('#price-main').text(`€ ${price.toFixed(2)}`);
        $('#price-original').addClass('d-none');
        $('#price-discount').addClass('d-none');
    }

    $('#btn-add-cart').prop('disabled', currentVariant.stock <= 0);
}

function updateStock() {
    if (!currentVariant) {
        $('#stock-info').text('');
        return;
    }

    if (currentVariant.stock <= 0) {
        $('#stock-info').html('<span class="text-danger">Esaurito</span>');
    } else if (currentVariant.stock <= 5) {
        $('#stock-info').html(`<span class="text-warning">Ultimi ${currentVariant.stock} disponibili</span>`);
    } else {
        $('#stock-info').html('<span class="text-success">Disponibile</span>');
    }

    // Aggiorna max quantità
    $('#qty-input').attr('max', currentVariant.stock);
    if (parseInt($('#qty-input').val()) > currentVariant.stock) {
        $('#qty-input').val(currentVariant.stock);
    }
}

function loadImages(productId) {
    $.ajax({
        url: '../SCRIPTS/APIs/products/images.php',
        type: 'GET',
        data: { productid: productId },
        dataType: 'json',
        success: function (response) {
            if (response.status === 1) {
                setImages(response.images);
            }
        }
    });
}

function updateImages() {
    if (!currentVariant || !currentVariant.images || currentVariant.images.length === 0) return;

    setImages(currentVariant.images);
}

function setImages(images) {
    if (!images || images.length === 0) return;

    const basePath  = '../IMAGES/Products/';
    const mainImg   = $('#main-image');
    const thumbsContainer = $('#thumbnails');

    mainImg.attr('src', basePath + images[0].filename);
    thumbsContainer.empty();

    images.forEach(function (img, i) {
        const thumb = $(`<img src="${basePath + img.filename}" class="thumb ${i === 0 ? 'active' : ''}" alt="">`);
        thumb.on('click', function () {
            mainImg.attr('src', basePath + img.filename);
            $('.thumb').removeClass('active');
            thumb.addClass('active');
        });
        thumbsContainer.append(thumb);
    });
}

function showNotFound() {
    $('#loading').addClass('d-none');
    $('#not-found').removeClass('d-none');
}

// ===================== CATEGORIE NAVBAR =====================
function loadCategories() {
    $.ajax({
        url: '../SCRIPTS/APIs/categories.php',
        method: 'GET',
        dataType: 'json',
        success: function (data) {
            const iconMap = {
                'elettronica': 'bi-phone',    'casa': 'bi-house-door',
                'giochi': 'bi-controller',    'sport': 'bi-bicycle',
                'abbigliamento': 'bi-bag',    'accessori': 'bi-watch',
                'libri': 'bi-book',           'giardino': 'bi-flower1',
                'beauty': 'bi-heart-pulse',   'cibo': 'bi-cup-straw',
                'default': 'bi-grid'
            };

            function getIcon(name) {
                const lower = (name || '').toLowerCase();
                for (const key in iconMap) {
                    if (key !== 'default' && lower.includes(key)) return iconMap[key];
                }
                return iconMap.default;
            }

            const html = data.map(cat => `
                <div class="col-6 col-md-3">
                    <div class="card category-item border-0 shadow-sm rounded-3 p-3 text-center"
                         onclick="window.location.href='search.html?category=${cat.id}'">
                        <i class="bi ${getIcon(cat.name)} fs-2 text-primary mb-2"></i>
                        <span class="fw-semibold">${cat.name}</span>
                    </div>
                </div>
            `).join('');

            $('#categories-container').html(html);
        }
    });
}