<?php
    include "../connection.php";
    session_start();

    //controllare se lo user è loggato o meno
    if(!isset($_SESSION["cart_id"])){
        echo json_encode(["status"=>-1,"message"=>"user non loggato"]);
        exit;
    }

    $cart_id = $_SESSION["cart_id"];

    if($cart_id == null){
        echo json_encode(["status"=>0,"message"=>"non hai prodotti nel carrello"]);
        exit;
    }
    
    //acqusizione dei prodotti dal carrello dello user
    $cart_id = $_SESSION["cart_id"];
    
    $query = "SELECT 
                p.nome, 
                p.description, 
                pv.price, 
                pi.url_image
                pv.current_price,
                od.quantity
              FROM orders o
              INNER JOIN order_details od ON o.id = od.id_order 
              INNER JOIN product_variants pv ON pv.id = od.id_variant
              INNER JOIN products p ON p.id = pv.id_product
              INNER JOIN product_images pi ON pi.id = (
                  SELECT id 
                  FROM product_images  pi
                  WHERE id_variant = pv.id 
                  ORDER BY pi.priority ASC 
                  LIMIT 1
              )
              WHERE o.id = " .$cart_id;

    $result = $conn->query($query);

    if($result->num_rows==0){
        echo json_encode(["status"=>0,"message"=>"non hai prodotti nel carrello"]);
        exit;
    }

    $products = [];

    while($row = $result->fetch_assoc()){
        $products[] = $row;
    }

    //invio prodotti al client
    echo json_encode(["status" => 1,"message" => "prodotti recuperati con successo","products" => $products]);

    exit;
?>