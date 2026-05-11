<?php
    session_start();
    include "../connection.php";

    $cart_id = $_SESSION["cart_id"];

    $query = "UPDATE orders SET id_status = 1 WHERE id_cart = $cart_id";
    $result = $conn->query($query);

    if(!$result){
        echo json_encode(["status"=>-1,"message"=>"pagamento fallito"]);
        exit();
    }

    //aggiunta record alla tabella payments
    $query = "INSERT INTO payments (cart_id) VALUES ($cart_id)";
?>