$(document).ready(function(){
    $.ajax({
        url: '../SCRIPTS/APIs/userpage.php',
        dataType: 'json',

        success: function(response){
    if(response.status == 0){
        window.location.href = "../ASSETS/login.html";
    } else {
        const user = response.user;
        $("#email").text(user.email);
        $("#name").text(user.first_name);
        $("#lastname").text(user.last_name);
        $("#dob").text(user.dob);
        $("#telephone").text(user.telephone || "Vuoto");

        console.log($("#profile_img").attr("src")); // vedi il path attuale
        $("#profile_img").attr("src", "/Progetto-di-fine-anno/Assets/IMAGES/Users_images/default.png");

        const addresses = response.addresses;
        $("#addresses").empty();
        let addresses_html = "";
        addresses.forEach(element => {
            addresses_html += `
                <div class="address-card">
                    <div class="address-info">
                        <span class="address-main">${element.street_name}, ${element.house_number}</span>
                        <span class="address-secondary">${element.postal_code} ${element.city} — ${element.country}</span>
                    </div>
                    <div class="address-actions">
                        <button class="btn btn-primary btn-small">MODIFICA</button>
                        <button class="btn btn-outline btn-small">IMPOSTA PREDEFINITO</button>
                    </div>
                </div>`;
        });
        $("#addresses").html(addresses_html);
    }
},

        error: function(xhr, status, error) {
            console.error(error);
        }
    });
});