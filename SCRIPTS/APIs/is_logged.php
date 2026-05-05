<?php
    session_start();

    if(isset($_SESSION["user_id"])){
        echo json_encode(["status" => 1, "message" => "Utente loggato"]);
    }else{
        echo json_encode(["status" => 0, "message" => "Utente non loggato"]);
    }