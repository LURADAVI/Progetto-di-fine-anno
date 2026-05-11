$(document).ready(function(){

    $.ajax({
        url: '../SCRIPTS/APIs/userpage.php',
        dataType: 'json',
        success: function(response){
            if(response.status == 0){

                //user non loggato, porta all pagina di login
                window.location.replace("../ASSETS/login.html");
            }
            else {
                const user = response.user;
                $("#email").text(user.email);
                $("#name").text(user.first_name);
                $("#lastname").text(user.last_name);
                $("#dob").text(user.dob);
                $("#telephone").text(user.telephone || "Vuoto");

                const img = user.profile_img
                    ? `/Progetto-di-fine-anno/Assets/IMAGES/Users_images/${user.profile_img}.png`
                    : `/Progetto-di-fine-anno/Assets/IMAGES/Users_images/default.png`;

                $("#profile_img").attr("src", img);

                putAddresses(response.addresses);
            }
        },
        error: function(xhr, status, error) {
            console.error(error);
        }
    });

    // ── MODAL ─────────────────────────────────────────
    $("#btn-add-address").on("click", function(){
        $("#modal-overlay").show();
    });

    $("#btn-close-modal").on("click", function(){
        $("#modal-overlay").hide();
    });

    $("#modal-overlay").on("click", function(e){
        if($(e.target).is("#modal-overlay")){
            $("#modal-overlay").hide();
        }
    });

    $("#btn-save-address").on("click", function(){
        const data = {
            via:    $("#input-via").val().trim(),
            civico: $("#input-civico").val().trim(),
            citta:  $("#input-citta").val().trim(),
            cap:    $("#input-cap").val().trim(),
            stato:  "Italia"
        };

        if(Object.values(data).some(v => v === "")){
            alert("Compila tutti i campi");
            return;
        }

        $.ajax({
            url: "../SCRIPTS/APIs/add_address.php",
            method: "POST",
            dataType: "json",
            data: data,
            success: function(response){
                if(response.status === 1){
                    $("#modal-overlay").hide();
                    putAddresses(response.addresses);
                } else {
                    alert(response.message);
                }
            },
            error: function(xhr, status, error){
                console.error(error);
            }
        });
    });

    // ── AUTOCOMPLETE CITTÀ ────────────────────────────
    let selectedCity = null;
    let cityTimer = null;
    let viaTimer = null;

    $("#input-citta").on("input", function(){
        const q = $(this).val().trim();
        clearTimeout(cityTimer);

        if(q.length < 3){
            $("#citta-suggestions").hide().empty();
            return;
        }

        cityTimer = setTimeout(function(){
            $.ajax({
                url: "https://nominatim.openstreetmap.org/search",
                method: "GET",
                dataType: "json",
                data: {
                    q: q,
                    featuretype: "city",
                    format: "json",
                    addressdetails: 1,
                    limit: 5,
                    countrycodes: "it",
                    "accept-language": "it"
                },
                headers: { "User-Agent": "progetto-di-fine-anno" },
                success: function(results){
                    $("#citta-suggestions").empty().show();

                    if(results.length === 0){
                        $("#citta-suggestions").hide();
                        return;
                    }

                    results.forEach(function(r){
                        const city = r.address.city || r.address.town || r.address.village || r.display_name;
                        const country = r.address.country || "";
                        const cap = r.address.postcode || "";

                        $("<li>").text(`${city} — ${country}`)
                            .on("click", function(){
                                selectedCity = {
                                    name: city,
                                    country: country,
                                    cap: cap,
                                    lat: r.lat,
                                    lon: r.lon
                                };
                                $("#input-citta").val(city);
                                $("#input-cap").val(cap);
                                $("#citta-suggestions").hide().empty();
                                $("#input-via").prop("disabled", false).focus();
                            })
                            .appendTo("#citta-suggestions");
                    });
                }
            });
        }, 350);
    });

    // ── AUTOCOMPLETE VIA ──────────────────────────────
    $("#input-via").on("input", function(){
        const q = $(this).val().trim();
        clearTimeout(viaTimer);

        if(q.length < 3 || !selectedCity){
            $("#via-suggestions").hide().empty();
            return;
        }

        viaTimer = setTimeout(function(){
            $.ajax({
                url: "https://nominatim.openstreetmap.org/search",
                method: "GET",
                dataType: "json",
                data: {
                    q: q + ", " + selectedCity.name,
                    format: "json",
                    addressdetails: 1,
                    limit: 6,
                    countrycodes: "it",
                    "accept-language": "it"
                },
                headers: { "User-Agent": "progetto-di-fine-anno" },
                success: function(results){
                    $("#via-suggestions").empty();

                    const streets = results.filter(r =>
                        r.address.road || r.type === "highway"
                    );

                    if(streets.length === 0){
                        $("#via-suggestions").hide();
                        return;
                    }

                    $("#via-suggestions").show();
                    streets.forEach(function(r){
                        const street = r.address.road || r.display_name.split(",")[0];

                        $("<li>").text(street)
                            .on("click", function(){
                                $("#input-via").val(street);
                                $("#via-suggestions").hide().empty();
                            })
                            .appendTo("#via-suggestions");
                    });
                }
            });
        }, 350);
    });

    // chiudi suggestions cliccando fuori
    $(document).on("click", function(e){
        if(!$(e.target).closest("#input-citta, #citta-suggestions").length){
            $("#citta-suggestions").hide().empty();
        }
        if(!$(e.target).closest("#input-via, #via-suggestions").length){
            $("#via-suggestions").hide().empty();
        }
    });

    // ── FUNZIONE INDIRIZZI ────────────────────────────
    function putAddresses(addresses){
        $("#addresses").empty();
        let addresses_html = "";

        addresses.forEach(function(element){
            const pred = element.id_type == 1
                ? `<button class="btn btn-default-active btn-small" disabled>✓ PREDEFINITO</button>`
                : `<button class="btn btn-outline btn-small" data-id_addr="${element.id}">IMPOSTA COME PREDEFINITO</button>`;

            addresses_html += `
                <div class="address-card">
                    <div class="address-info">
                        <span class="address-main">${element.street_name}, ${element.house_number}</span>
                        <span class="address-secondary">${element.postal_code} ${element.city} — ${element.country}</span>
                    </div>
                    <div class="address-actions">
                        <button class="btn btn-primary btn-small">MODIFICA</button>
                        ${pred}
                    </div>
                </div>`;
        });

        $("#addresses").html(addresses_html);
    }

    $(document).on("click", ".btn-outline[data-id_addr]", function(){
        const id_address = $(this).data("id_addr");

        $.ajax({
            url: "../SCRIPTS/APIs/set_default_address.php",
            method: "POST",
            dataType: "json",
            data: { id_address: id_address },
            success: function(response){
                if(response.status === 1){
                    putAddresses(response.addresses);
                } else {
                    alert(response.message);
                }
            },
            error: function(xhr, status, error){
                console.error(error);
            }
        });
    });

    $("#btn-logout").on("click", function(){
        $.ajax({
            url: "../SCRIPTS/APIs/logout.php",
            dataType: "json",
            success: function(response){
                if(response.status === 1){
                    window.location.href = "homepage.html";
                }
            },
            error: function(xhr, status, error){
                console.error(error);
            }
        });
    });

});