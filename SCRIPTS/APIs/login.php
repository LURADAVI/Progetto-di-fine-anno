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

    $id = $user['id'];
    //creazione della sessione dopo che il login è andato a buon fine
    $_SESSION['user_id'] = $user['id'];
    $_SESSION['logged_in'] = true;

    //salvare id del carrello nella sessione
    $query = "SELECT id FROM orders WHERE id_user = ".$id." AND id_status =0";
    $result= $conn->query($query);

    if($result && $result->num_rows > 0){
        $order = $result->fetch_assoc();
        $_SESSION['cart_id'] = $order['id'];
    }
    else{
        $_SESSION['cart_id'] = null;
    }

    echo json_encode(["status" => 1,"message" => "Login riuscito"]);