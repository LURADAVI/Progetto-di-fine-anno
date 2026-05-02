<?php
    session_start();
    include "connection.php";


    header('Content-Type: application/json');

    if(isset($_SESSION["user_id"])){
        $id = $_SESSION['user_id'];
        $sql = "SELECT email, first_name, last_name, dob, telephone, profile_img FROM users where id = $id";
        $res = $conn->query($sql);
        
        $user = $res->fetch_assoc();

        $sql = "SELECT a.id, country, city, street_name, house_number, postal_code, ua.id_type 
                 FROM addresses as a INNER JOIN user_addresses AS ua ON a.id = ua.id_address
                                     INNER JOIN users AS u ON ua.id_user = u.id
                                     INNER JOIN address_types AS adt ON ua.id_type = adt.id
                 WHERE u.id = $id";

        $res = $conn->query($sql);
        $addresses = $res->fetch_all(MYSQLI_ASSOC);
        
        echo json_encode([
            "status" => 1,
            "user" => $user,
            "addresses" => $addresses
        ]);
        exit();
    }
    else{
        echo json_encode(["status"=>0,"message"=>"user non loggato"]);
    }
?>