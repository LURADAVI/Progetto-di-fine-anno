

$(document).ready(function() {
    loadCategories();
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
