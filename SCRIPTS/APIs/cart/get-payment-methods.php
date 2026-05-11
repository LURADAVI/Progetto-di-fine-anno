<?php
    session_start();
    include "../connection.php";

    $query = "SELECT * FROM payment_methods";
    $result = $conn->query($query);

    if($result->num_rows > 0){
        $payment_methods = [];
        while($row = $result->fetch_assoc()){
            $payment_methods[] = $row;
        }
        echo json_encode(["status"=>1,"payment_methods"=>$payment_methods]);
        exit();
    }

    echo json_encode(["status"=>0,"message"=>"Nessun metodo di pagamento disponibile"]);
?>