<?php
header('Content-Type: application/json');

include 'db_connection.php';

// Recupero dati
$nome = $_POST['nome'] ?? '';
$cognome = $_POST['cognome'] ?? '';
$email = $_POST['email'] ?? '';
$password = $_POST['password'] ?? '';
$data_nascita = $_POST['data_nascita'] ?? '';
$telefono = $_POST['telefono'] ?? '';

// Validazione base
if (!$nome || !$cognome || !$email || !$password) {
    echo json_encode(["status" =>-1,"message" => "Campi obbligatori mancanti"]);
    exit;
}

// Controllo email già esistente
$stmt = $conn->prepare("SELECT id FROM utenti WHERE email = ?");
$stmt->bind_param("s", $email);
$stmt->execute();
$result = $stmt->get_result();

if ($result->num_rows > 0) {
    echo json_encode(["success" => 0,"message" => "Email già registrata"]);
    exit;
}

// Hash password
$password_hash = md5($password);

// Inserimento utente
$stmt = $conn->prepare("INSERT INTO utenti (nome, cognome, email, password, data_nascita, telefono) VALUES (?, ?, ?, ?, ?, ?)");

$stmt->bind_param("ssssss", $nome, $cognome, $email, $password_hash, $data_nascita, $telefono);

if ($stmt->execute()) {
    echo json_encode(["success" => 1,"message" => "Registrazione completata"]);
}
else{
    echo json_encode(["success" => 0,"message" => "Errore durante la registrazione"]);
}