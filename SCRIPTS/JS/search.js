const PAGE_SIZE = 12;
let currentPage = 1;
let currentQuery = '';
let currentCategory = null;
let currentFilters = {};

$(document).ready(function () {

    // Leggi parametri URL
    const params = new URLSearchParams(window.location.search);
    currentQuery    = params.get('q')        || '';
    currentCategory = params.get('category') ? parseInt(params.get('category')) : null;

    $('#search-input').val(currentQuery);
    $('#search-query-label').text(currentQuery ? `"${currentQuery}"` : 'Tutti i prodotti');

    loadCategories();
    searchProducts();

    // Cerca per testo
    $('#btn-search').on('click', function () {
        const q = $('#search-input').val().trim();
        window.location.href = 'search.html?q=' + encodeURIComponent(q);
    });

    $('#search-input').on('keydown', function (e) {
        if (e.key === 'Enter') $('#btn-search').click();
    });

    // Applica filtri
    $('#btn-apply-filters').on('click', function () {
        currentPage = 1;
        currentCategory = $('input[name="filter-category"]:checked').val() || null;
        currentFilters = {
            price_min: $('#price-min').val(),
            price_max: $('#price-max').val(),
            sort:      $('#sort-select').val(),
        };
        searchProducts();
    });

    // Reset filtri
    $('#btn-reset-filters').on('click', function () {
        currentPage     = 1;
        currentCategory = null;
        currentFilters  = {};
        $('input[name="filter-category"]').prop('checked', false);
        $('#price-min').val('');
        $('#price-max').val('');
        $('#sort-select').val('relevance');
        searchProducts();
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
});

function searchProducts() {
    $('#products-grid').html(`
        <div class="col-12 text-center py-5">
            <div class="spinner-border text-primary" role="status"></div>
        </div>
    `);

    const data = {
        q:         currentQuery,
        page:      currentPage,
        page_size: PAGE_SIZE,
        sort:      currentFilters.sort      || 'relevance',
        price_min: currentFilters.price_min || '',
        price_max: currentFilters.price_max || '',
    };

    if (currentCategory) data.category = currentCategory;

    $.ajax({
        url: '../SCRIPTS/APIs/search.php',
        method: 'GET',
        dataType: 'json',
        data: data,
        success: function (response) {
            showProducts(response.products, response.total);
        },
        error: function () {
            showProducts([], 0);
        }
    });
}

function showProducts(products, total) {
    const grid = $('#products-grid');
    grid.empty();

    const totalPages = Math.ceil(total / PAGE_SIZE) || 1;
    $('#results-count').text(total);
    $('#current-page-label').text(currentPage);
    $('#total-pages-label').text(totalPages);

    if (!products || products.length === 0) {
        $('#no-results').removeClass('d-none');
        $('#pagination-nav').hide();
        return;
    }

    $('#no-results').addClass('d-none');
    $('#pagination-nav').show();

    products.forEach(function (p) {
        const price     = parseFloat(p.price).toFixed(2);
        const discount  = parseFloat(p.discount || 0);
        const imgSrc    = p.image || 'IMAGES/DigiShelf/logo.png';

        let priceHtml = `<p class="text-primary fw-bold mb-0">€ ${price}</p>`;
        if (discount > 0) {
            const original = (parseFloat(p.price) / (1 - discount / 100)).toFixed(2);
            priceHtml = `
                <p class="text-primary fw-bold mb-0">€ ${price}
                    <span class="badge bg-danger ms-1">-${discount}%</span>
                </p>
                <p class="text-muted small text-decoration-line-through mb-0">€ ${original}</p>
            `;
        }

        grid.append(`
            <div class="col">
                <div class="card product-card p-2 h-100" onclick="window.location.href='product.html?productid=${p.id}'" style="cursor:pointer;">
                    <img src="${imgSrc}" alt="${p.name}">
                    <div class="card-body px-1 pb-1 pt-2">
                        <p class="text-muted small mb-0">${p.brand || ''}</p>
                        <h6 class="card-title mb-1 fw-semibold">${p.name}</h6>
                        ${priceHtml}
                    </div>
                </div>
            </div>
        `);
    });

    renderPagination(totalPages);
}

function renderPagination(totalPages) {
    const pagination = $('#pagination');
    pagination.empty();

    if (totalPages <= 1) return;

    pagination.append(`
        <li class="page-item ${currentPage === 1 ? 'disabled' : ''}">
            <a class="page-link" href="#" data-page="${currentPage - 1}">
                <i class="bi bi-chevron-left"></i>
            </a>
        </li>
    `);

    for (let i = 1; i <= totalPages; i++) {
        if (totalPages > 7 && i > 2 && i < totalPages - 1 && Math.abs(i - currentPage) > 1) {
            if (i === 3 || i === totalPages - 2) {
                pagination.append(`<li class="page-item disabled"><span class="page-link">…</span></li>`);
            }
            continue;
        }
        pagination.append(`
            <li class="page-item ${i === currentPage ? 'active' : ''}">
                <a class="page-link" href="#" data-page="${i}">${i}</a>
            </li>
        `);
    }

    pagination.append(`
        <li class="page-item ${currentPage === totalPages ? 'disabled' : ''}">
            <a class="page-link" href="#" data-page="${currentPage + 1}">
                <i class="bi bi-chevron-right"></i>
            </a>
        </li>
    `);

    pagination.find('.page-link[data-page]').on('click', function (e) {
        e.preventDefault();
        const page = parseInt($(this).data('page'));
        if (page < 1 || page > totalPages) return;
        currentPage = page;
        searchProducts();
        window.scrollTo({ top: 0, behavior: 'smooth' });
    });
}

function loadCategories() {
    $.ajax({
        url: '../SCRIPTS/APIs/categories.php',
        method: 'GET',
        dataType: 'json',
        success: function (data) {
            showCategoriesModal(data);
            showCategoriesFilter(data);

            // Seleziona categoria da URL se presente
            if (currentCategory) {
                $(`#cat-${currentCategory}`).prop('checked', true);
            }
        }
    });
}

function showCategoriesModal(data) {
    const iconMap = {
        'elettronica': 'bi-phone',    'casa': 'bi-house-door',
        'giochi': 'bi-controller',    'sport': 'bi-bicycle',
        'abbigliamento': 'bi-bag',    'accessori': 'bi-watch',
        'libri': 'bi-book',           'giardino': 'bi-flower1',
        'beauty': 'bi-heart-pulse',   'food': 'bi-cup-straw',
        'cibo': 'bi-cup-straw',       'default': 'bi-grid'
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
                 onclick="filterByCategory(${cat.id})">
                <i class="bi ${getIcon(cat.name)} fs-2 text-primary mb-2"></i>
                <span class="fw-semibold">${cat.name}</span>
            </div>
        </div>
    `).join('');

    $('#categories-container').html(html);
}

function showCategoriesFilter(data) {
    const html = data.map(cat => `
        <div class="form-check">
            <input class="form-check-input" type="radio" name="filter-category"
                   id="cat-${cat.id}" value="${cat.id}">
            <label class="form-check-label small" for="cat-${cat.id}">${cat.name}</label>
        </div>
    `).join('');

    $('#filter-categories').html(html);
}

function filterByCategory(id) {
    currentPage     = 1;
    currentCategory = id;
    $(`#cat-${id}`).prop('checked', true);
    bootstrap.Modal.getInstance(document.getElementById('categorieModal'))?.hide();
    searchProducts();
}



