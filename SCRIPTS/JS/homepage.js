

$(document).ready(function() {
    loadCategories();
});

function loadCategories() {
    $.ajax({
        url: '../SCRIPTS/APIs/categories.php',
        method: 'GET',
        dataType: 'json',
        success: function(response){
            if(response.status==1){
                showCategories(data.message);
            }
        },
        error: function(xhr, status, error) {
            console.error("errore. "+error);
        }
    });
}

function showCategories(data){
    
}