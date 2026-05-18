<?php
    session_start();
    require_once("../connection.php");

    $user_id = $_SESSION["user_id"];

    //prendere indirizzi dell'utente
    $query = "SELECT street_name, house_number, city, postal_code FROM addresses a INNER JOIN user_addresses ua ON a.id = ua.id_address WHERE ua.id_user = $user_id";
    $result = $conn->query($query);

    $addresses = [];

    if($result->num_rows > 0){
        while($row = $result->fetch_assoc()){
            $addresses[] = $row;
        }
        echo json_encode(["status"=>1,"message"=>$addresses]);
    }
    else{
        echo json_encode(["status"=>0,"message"=>"non hai indirizzi salvati"]);
    }
?>