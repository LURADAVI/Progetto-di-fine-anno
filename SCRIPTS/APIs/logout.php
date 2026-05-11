<?php
    session_start();

    session_unset();    
    session_destroy();    


    setcookie(session_name(), '', time() - 3600, '/');

    // Reindirizza l'utente alla homepage
    echo json_encode(["status" => 1, "message" => "Logout effettuato"]);
    exit();
?>
