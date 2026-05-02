<?php
session_start();
include "connection.php";

header('Content-Type: application/json');

if(!isset($_SESSION["user_id"])){
    echo json_encode(["status" => 0, "message" => "utente non loggato"]);
    exit();
}

$id_user = $_SESSION["user_id"];
$id_address = $_POST["id_address"] ?? "";

if($id_address === ""){
    echo json_encode(["status" => 0, "message" => "id_address mancante"]);
    exit();
}

// vecchio predefinito → 2
$conn->query("UPDATE user_addresses SET id_type = 2 WHERE id_user = $id_user AND id_type = 1");

// nuovo predefinito → 1
$conn->query("UPDATE user_addresses SET id_type = 1 WHERE id_user = $id_user AND id_address = $id_address");

// ritorna gli indirizzi aggiornati
$res = $conn->query("SELECT a.id, country, city, street_name, house_number, postal_code, ua.id_type 
                      FROM addresses AS a 
                      INNER JOIN user_addresses AS ua ON a.id = ua.id_address
                      WHERE ua.id_user = $id_user");
$addresses = $res->fetch_all(MYSQLI_ASSOC);

echo json_encode(["status" => 1, "message" => "predefinito aggiornato", "addresses" => $addresses]);
exit();
?>