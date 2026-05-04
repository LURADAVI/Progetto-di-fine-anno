<?php
    session_start();

    //controllare se lo user è loggato o meno
    if(!isset($_SESSION["user_id"])){
        echo json_encode(["status"=>0,"message"=>"user non loggato"]);
        exit;
    }
    
    echo json_encode(["status"=>1,"message"=>"user loggato"]);
?>