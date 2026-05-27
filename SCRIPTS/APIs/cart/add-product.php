<?php
    session_start();
    include("../connection.php");

    // Verifica se l'utente è loggato
    if (!isset($_SESSION["user_id"])) {
        echo json_encode(["status" => 0, "message" => "Utente non loggato"]);
        exit();
    }

    // Ottieni i dati inviati
    $data = json_decode(file_get_contents("php://input"), true);

    if (!isset($data["variant_id"]) || !isset($data["quantity"])) {
        echo json_encode(["status" => -1, "message" => "Dati mancanti"]);
        exit();
    }

    $user_id = $_SESSION["user_id"];
    $variant_id = intval($data["variant_id"]);
    $quantity = intval($data["quantity"]);

    // Valida la quantità
    if ($quantity < 1) {
        echo json_encode(["status" => -1, "message" => "Quantità non valida"]);
        exit();
    }

    // Verifica che la variante esista e abbia stock sufficiente
    $check_variant = "SELECT stock FROM product_variants WHERE id = $variant_id";
    $result_variant = $conn->query($check_variant);

    if (!$result_variant || $result_variant->num_rows === 0) {
        echo json_encode(["status" => -1, "message" => "Variante non trovata"]);
        exit();
    }

    $variant = $result_variant->fetch_assoc();
    if ($variant["stock"] < $quantity) {
        echo json_encode(["status" => -1, "message" => "Stock insufficiente"]);
        exit();
    }

    // Crea o recupera il carrello (usa status = 1 "In attesa" per i carrelli)
    $check_cart = "SELECT id FROM orders WHERE id_user = $user_id AND id_status = 1 LIMIT 1";
    $result_cart = $conn->query($check_cart);

    if ($result_cart->num_rows === 0) {
        // Crea un nuovo ordine/carrello con indirizzo temporaneo
        $create_address = "INSERT INTO order_address (full_name, email, telephone, country, city, street_name, house_number, postal_code) 
                           VALUES ('Temporaneo', '', '', '', '', '', '', '')";
        if (!$conn->query($create_address)) {
            echo json_encode(["status" => -1, "message" => "Errore nella creazione dell'indirizzo"]);
            exit();
        }
        $address_id = $conn->insert_id;

        // Crea un nuovo ordine/carrello
        $create_cart = "INSERT INTO orders (id_user, id_status, id_address) VALUES ($user_id, 1, $address_id)";
        if (!$conn->query($create_cart)) {
            echo json_encode(["status" => -1, "message" => "Errore nella creazione del carrello"]);
            exit();
        }
        $cart_id = $conn->insert_id;
        $_SESSION["cart_id"] = $cart_id;
    } else {
        $cart = $result_cart->fetch_assoc();
        $cart_id = $cart["id"];
        $_SESSION["cart_id"] = $cart_id;
    }

    // Verifica se il prodotto è già nel carrello
    $check_item = "SELECT id, quantity FROM order_details WHERE id_order = $cart_id AND id_variant = $variant_id";
    $result_item = $conn->query($check_item);

    if ($result_item->num_rows > 0) {
        // Aggiorna la quantità
        $item = $result_item->fetch_assoc();
        $new_quantity = $item["quantity"] + $quantity;

        // Verifica nuovamente lo stock
        if ($variant["stock"] < $new_quantity) {
            echo json_encode(["status" => -1, "message" => "Stock insufficiente per questa quantità"]);
            exit();
        }

        $item_id = $item["id"];
        $update_item = "UPDATE order_details SET quantity = $new_quantity WHERE id = $item_id";
        if (!$conn->query($update_item)) {
            echo json_encode(["status" => -1, "message" => "Errore nell'aggiornamento del carrello"]);
            exit();
        }
    } else {
        // Inserisci nuovo prodotto nel carrello
        // Prendi il prezzo dalla variante
        $get_price = "SELECT price FROM product_variants WHERE id = $variant_id";
        $result_price = $conn->query($get_price);
        $price_data = $result_price->fetch_assoc();
        $price = $price_data["price"];

        $insert_item = "INSERT INTO order_details (id_order, id_variant, current_u_price, quantity) 
                        VALUES ($cart_id, $variant_id, $price, $quantity)";
        if (!$conn->query($insert_item)) {
            echo json_encode(["status" => -1, "message" => "Errore nell'aggiunta al carrello"]);
            exit();
        }
    }

    echo json_encode(["status" => 1, "message" => "Prodotto aggiunto al carrello"]);
?>