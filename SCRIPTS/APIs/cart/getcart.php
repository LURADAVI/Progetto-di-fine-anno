<?php
    include "../connection.php";
    session_start();

    //controllare se lo user è loggato o meno
    if(!isset($_SESSION["user_id"])){
        echo json_encode(["status"=>-1,"message"=>"user non loggato"]);
        exit;
    }

    //controllo se abbiamo un carrello attivo
    if(!isset($_SESSION["cart_id"])){
        echo json_encode(["status"=>0,"message"=>"non hai nessun prodotto nel carrello"]);
        exit;
    }
    $cart_id = $_SESSION["cart_id"];
    
    $query = "SELECT 
                p.nome AS name, 
                p.description, 
                pv.price, 
                pi.url_image, 
                pv.current_price, 
                od.quantity 
              FROM orders o 
              INNER JOIN order_details od ON o.id = od.id_order 
              INNER JOIN product_variants pv ON pv.id = od.id_variant 
              INNER JOIN products p ON p.id = pv.id_product 
              INNER JOIN product_images pi ON pi.id = ( 
                  SELECT id 
                  FROM product_images pi_sub 
                  WHERE id_variant = pv.id 
                  ORDER BY priority ASC 
                  LIMIT 1 
              ) 
              WHERE o.id = " . intval($cart_id);

    $result = $conn->query($query);

    if(!$result){
        echo json_encode(["status"=>-1,"message"=>"errore nella query"]);
        exit;
    }

    $products = [];

    while($row = $result->fetch_assoc()){
        $products[] = $row;
    }

    //invio prodotti al client
    echo json_encode(["status" => 1, "message" => $products, "products" => $products, "info" => "prodotti recuperati con successo"]);

    exit;
?>