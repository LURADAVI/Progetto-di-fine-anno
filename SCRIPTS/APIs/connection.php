<?php

$conn = new mysqli("localhost", "root", "", "ecommerce_site", 3306);

if ($conn->connect_error) {
    // NON stampiamo HTML/JSON qui, solo blocchiamo
    http_response_code(500);
    exit("Database connection failed");
}

$conn->set_charset("utf8mb4");