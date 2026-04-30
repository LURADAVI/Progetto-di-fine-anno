$(document).ready(function(){
    $.ajax({
        url: '../SCRIPTS/APIs/userpage.php',
        method: 'GET',
        dataType: 'json',

        success: function(response){
            if(response.status == 0){
                window.location.href = "../ASSETS/login.html";
            } else {
                console.log(response.message);
            }
        },

        error: function(xhr, status, error) {
            console.error(error);
        }
    });
});