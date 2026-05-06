<?php
    include "connection.php";
    session_start();

    //controllare se lo user è loggato o meno
    if(!isset($_SESSION["user_id"])){
        echo json_encode(["status"=>-1,"message"=>"user non loggato"]);
        exit;
    }
    
    $user_id = $_SESSION["user_id"];
    //acqusizione dei prodotti carrello dello user
    $query = "SELECT * FROM orders o ";
    $query .= "INNER JOIN order_details od ON o.id = od.orderid ";
    $query .= "WHERE o.userid = $user_id AND o.statusid = 0";

    $result = $conn->query($query);

    if($result->num_rows==0){
        echo json_encode(["status"=>0,"message"=>"non hai prodotti nel carrello"]);
        exit;
    }

    $products = [];

    while($row = $result->fetch_assoc()){
        $products[] = $row;
    }

    // Invio dei dati al client in formato JSON
    echo json_encode(["status" => 1,"message" => "prodotti recuperati con successo","products" => $products]);

    exit;
?>