// filepath: ../JS/homepage.js

document.addEventListener('DOMContentLoaded', function() {
    loadCategories();
});

function loadCategories() {
    const xhr = new XMLHttpRequest();
    xhr.open('GET', '../SCRIPTS/APIs/categories.php', true);
    
    xhr.onload = function() {
        if (xhr.status === 200) {
            try {
                const categories = JSON.parse(xhr.responseText);
                renderCategories(categories);
            } catch (e) {
                console.error('Errore nel parsing JSON:', e);
            }
        } else {
            console.error('Errore nella richiesta:', xhr.status);
        }
    };
    
    xhr.onerror = function() {
        console.error('Errore di connessione');
    };
    
    xhr.send();
}

function renderCategories(categories) {
    const container = document.getElementById('categories-container');
    if (!container) return;
    
    // Mappa icone per categoria
    const iconMap = {
        'elettronica': 'bi-laptop',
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
    
    // Trova l'icona appropriata per ogni categoria
    function getIcon(categoryName) {
        const lowerName = categoryName.toLowerCase();
        for (const [key, icon] of Object.entries(iconMap)) {
            if (lowerName.includes(key)) {
                return icon;
            }
        }
        return 'bi-grid';
    }
    
    let html = '';
    categories.forEach(function(category) {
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
    
    container.innerHTML = html;
}

function filterByCategory(categoryId) {
    console.log('Filtra per categoria:', categoryId);
    // Qui puoi implementare il filtro dei prodotti per categoria
}