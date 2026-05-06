<?php
// Avvia la sessione se non è già stata avviata
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

session_unset();    
session_destroy();    

// Elimina il cookie della sessione
setcookie(session_name(), '', time() - 3600, '/');

// Reindirizza l'utente alla homepage
header('Location: ../../ASSETS/homepage.html');
exit();
?>
