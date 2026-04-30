

$(document).ready(function() {
    loadCategories();
});

function loadCategories() {
    $.ajax({
        url: '../SCRIPTS/APIs/categories.php',
        method: 'GET',
        dataType: 'json',
        success: function(response){
            console.log(response);
        },
        error: function(xhr, status, error) {
            console.error("errore. "+error);
        }
    });
}

function renderCategories(categories) {
    const $container = $('#categories-container');
    if ($container.length === 0) return;

    // Mappa icone per categoria
    const iconMap = {
        'elettronica': 'bi-laptop',
        'casa': 'bi-house-door',
        'giochi': 'bi-controller',
        'sport': 'bi-bicycle',
        'abbigliamento': 'bi-bag',
        'accessori': 'bi-watch',
        'libri': 'bi-book',
        'giardino': 'bi-flower1',
        'beauty': 'bi-heart-pulse',
        'food': 'bi-cup-straw',
        'default': 'bi-grid'
    };

    function getIcon(categoryName) {
        const lowerName = categoryName.toLowerCase();
        for (const key in iconMap) {
            if (lowerName.includes(key)) {
                return iconMap[key];
            }
        }
        return iconMap['default'];
    }

    let html = '';

    $.each(categories, function(index, category) {
        const icon = getIcon(category.name);

        html += `
            <div class="col-6 col-md-3">
                <div class="category-card p-4 text-center border" style="cursor: pointer;" onclick="filterByCategory(${category.id})">
                    <i class="bi ${icon} fs-1 text-primary"></i>
                    <h5 class="mt-2">${category.name}</h5>
                </div>
            </div>
        `;
    });

    $container.html(html);
}

function filterByCategory(categoryId) {
    console.log('Filtra per categoria:', categoryId);
    // Implementa qui il filtro prodotti
}