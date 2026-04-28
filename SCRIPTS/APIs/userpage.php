<?php
    session_start();

    if(isset($_SESSION["user_id"])){
        echo json_encode(["status"=>1,"message"=>"user loggato"]);
        exit();
    }
    else{
        echo json_encode(["status"=>0,"message"=>"user non loggato"]);
    }
?>