<?php
// Test semplice per verificare se il PHP funziona

echo "Hello World!";

// Mostra versione di PHP
echo "\nPHP Version: " . phpversion();

// Test JSON
$test_data = [
    'id' => 1,
    'name' => 'Test Product',
    'price' => 29.99
];

echo "\nJSON Output:\n";
echo json_encode($test_data, JSON_PRETTY_PRINT);
?>
