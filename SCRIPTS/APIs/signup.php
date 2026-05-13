<?php

    header('Content-Type: application/json');

    require_once 'connection.php';

    if (!$conn) {
        echo json_encode([
            "success" => 0,
            "message" => "Connessione database non disponibile"
        ]);
        exit;
    }

    // Recupero dati
    $nome = trim($_POST['nome'] ?? '');
    $cognome = trim($_POST['cognome'] ?? '');
    $email = trim($_POST['email'] ?? '');
    $password = $_POST['password'] ?? '';
    $data_nascita = $_POST['data_nascita'] ?? '';
    $telefono = trim($_POST['telefono'] ?? '');

    // Validazione base
    if ($nome === '' || $cognome === '' || $email === '' || $password === '') {
        echo json_encode([
            "success" => 0,
            "message" => "Campi obbligatori mancanti"
        ]);
        exit;
    }

    // Controllo email esistente
    $result = $conn->query("SELECT id FROM users WHERE email = '$email'");

    if ($result->num_rows > 0){
        echo json_encode(["success" => 0,"message" => "Email già registrata"]);
        exit;
    }

    //hashing password
    $password_hash = password_hash($password, PASSWORD_DEFAULT);

    // Inserimento utente
    session_start();

    $stmt = $conn->prepare("
        INSERT INTO users (first_name, last_name, email, password, dob, telephone)
        VALUES (?, ?, ?, ?, ?, ?)
    ");

    if (!$stmt) {
        echo json_encode(["success" => 0, "message" => $conn->error]);
        exit;
    }

    $stmt->bind_param(
        "ssssss",
        $nome,
        $cognome,
        $email,
        $password_hash,
        $data_nascita,
        $telefono
    );

    if ($stmt->execute()) {
        $_SESSION['user_id'] = $conn->insert_id;
        echo json_encode(["success" => 1,"message" => "Registrazione completata"]);
    }
    else{
        echo json_encode(["success" => 0,"message" => "Errore durante la registrazione"]);
    }

    exit;