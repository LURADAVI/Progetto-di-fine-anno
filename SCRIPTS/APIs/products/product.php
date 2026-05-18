<?php
include "../connection.php";
header('Content-Type: application/json');

$productid = isset($_GET['productid']) ? (int)$_GET['productid'] : 0;

if (!$productid) {
    echo json_encode(["status" => 0, "message" => "ID prodotto mancante"]);
    exit;
}

// Info prodotto base
$query = "
    SELECT p.id, p.descriz AS title, p.description,
           b.descriz AS brand,
           s.shop_name AS seller
    FROM products AS p
    LEFT JOIN brands AS b  ON p.id_brand  = b.id
    LEFT JOIN sellers AS s ON p.id_seller = s.id
    WHERE p.id = $productid
";
$res     = $conn->query($query);
$product = $res->fetch_assoc();

if (!$product) {
    echo json_encode(["status" => 0, "message" => "Prodotto non trovato"]);
    exit;
}

// Attributi comuni del prodotto padre
$query_attrs = "
    SELECT a.descriz AS attribute, av.descriz AS value
    FROM product_attributes AS pa
    INNER JOIN attribute_values AS av ON pa.id_attribute_value = av.id
    INNER JOIN attributes AS a        ON av.id_attribute = a.id
    WHERE pa.id_product = $productid
";
$res_attrs = $conn->query($query_attrs);

$attributes = [];
while ($row = $res_attrs->fetch_assoc()) {
    $attributes[] = $row;
}

echo json_encode([
    "status"     => 1,
    "product"    => $product,
    "attributes" => $attributes,
    "message"    => "informazioni del prodotto"
]);

$conn->close();
?>