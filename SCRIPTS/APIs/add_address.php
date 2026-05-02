<?php
session_start();
include "connection.php";

header('Content-Type: application/json');

if(!isset($_SESSION["user_id"])){
    echo json_encode(["status" => 0, "message" => "utente non loggato"]);
    exit();
}

$id_user = $_SESSION["user_id"];
$via    = trim($_POST["via"]    ?? "");
$citta  = trim($_POST["citta"]  ?? "");
$civico = trim($_POST["civico"] ?? "");
$cap    = trim($_POST["cap"]    ?? "");
$stato  = trim($_POST["stato"]  ?? "");

if($via === "" || $citta === "" || $civico === "" || $cap === "" || $stato === ""){
    echo json_encode(["status" => 0, "message" => "campi mancanti"]);
    exit();
}

$hash = sha1($via . $citta . $civico . $cap . $stato);

$res = $conn->query("SELECT id FROM addresses WHERE hashed = '$hash'");
$row = $res->fetch_assoc();

if($row){
    $id_addr = $row["id"];
} else {
    $conn->query("INSERT INTO addresses (country, city, street_name, house_number, postal_code, hashed)
                  VALUES ('$stato', '$citta', '$via', '$civico', '$cap', '$hash')");
    $id_addr = $conn->insert_id;
}

$res = $conn->query("SELECT COUNT(*) as total FROM user_addresses WHERE id_user = $id_user");
$row = $res->fetch_assoc();
$id_type = ($row["total"] == 0) ? 1 : 2;

$conn->query("INSERT IGNORE INTO user_addresses (id_user, id_address, id_type)
               VALUES ($id_user, $id_addr, $id_type)");

$res = $conn->query("SELECT a.id, country, city, street_name, house_number, postal_code, ua.id_type 
                      FROM addresses AS a 
                      INNER JOIN user_addresses AS ua ON a.id = ua.id_address
                      WHERE ua.id_user = $id_user");
$addresses = $res->fetch_all(MYSQLI_ASSOC);

echo json_encode(["status" => 1, "message" => "indirizzo aggiunto", "addresses" => $addresses]);
exit();
?>