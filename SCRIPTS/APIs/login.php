<?php
    session_start();
    include "connection.php";

    header('Content-Type: application/json');

    $email = $_POST['email'] ?? '';
    $password = $_POST['password'] ?? '';

    if($email === "" || $password === ""){
        echo json_encode(["status" => 0,"message" => "Campi mancanti"]);
        exit;
    }

    // query (non sicura ma coerente con tuo esempio)
    $query = "SELECT id, password FROM users WHERE email = '$email'";
    $result = $conn->query($query);

    // email non trovata
    if(!$result || $result->num_rows === 0){
        echo json_encode(["status" => 0,"message" => "Email non trovata"]);
        exit;
    }

    $user = $result->fetch_assoc();

    //password sbagliata
    if(!password_verify($password, $user['password'])){
        echo json_encode(["status" => 0,"message" => "Password errata"]);
        exit;
    }

    //creazione della sessione dopo che il login è andato a buon fine
    $_SESSION['user_id'] = $user['id'];
    $_SESSION['logged_in'] = true;

    echo json_encode(["status" => 1,"message" => "Login riuscito"]);