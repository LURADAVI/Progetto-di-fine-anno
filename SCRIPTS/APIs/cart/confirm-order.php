<?php

    session_start();
    include "../connection.php";

    $cart_id = $_SESSION["cart_id"];

    //carrelo diventa ordine vero e proprio
    $query = "UPDATE orders SET id_status = 1 WHERE id_cart = $cart_id";
    $result = $conn->query($query);

    if(!$result){
        echo json_encode(["status"=>-1,"message"=>"pagamento fallito"]);
        exit();
    }

    //recezione del totale dell'ordine (query da sistemare)
    $query = "SELECT SUM(price * quantity) as total FROM cart_items WHERE id_cart = $cart_id";
    $result = $conn->query($query);

    $total = $result->fetch_assoc()["total"];
    $cart_id = $_SESSION["cart_id"];

    //aggiunta record alla tabella dei pagamenti
    $query = "INSERT INTO paymets (id_order, total, id_method, created_at)";
    $query .= " VALUES ($cart_id, $total, 1, NOW())";

    $result = $conn->query($query);
    if(!$result){
        echo json_encode(["status"=>-1,"message"=>"pagamento fallito"]);
        exit();
    }

    echo json_encode(["status"=>0,"message"=>"pagamento effettuato con successo"]);

    //eliminazione id del carrello
    unset($_SESSION["cart_id"]);


?>