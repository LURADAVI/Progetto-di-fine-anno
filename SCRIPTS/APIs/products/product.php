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

// Varianti del prodotto
$query_variants = "
    SELECT pv.id, pv.price, pv.discount_percent AS discount, pv.stock
    FROM product_variants AS pv
    WHERE pv.id_product = $productid
";
$res_variants = $conn->query($query_variants);

$variants = [];
while ($variant = $res_variants->fetch_assoc()) {
    $variant_id = $variant['id'];
    
    // Attributi specifici della variante
    $query_variant_attrs = "
        SELECT a.descriz AS attribute, av.descriz AS value
        FROM variant_attributes AS va
        INNER JOIN attribute_values AS av ON va.id_attribute_value = av.id
        INNER JOIN attributes AS a        ON av.id_attribute = a.id
        WHERE va.id_variant = $variant_id
    ";
    $res_variant_attrs = $conn->query($query_variant_attrs);
    
    $variant_attrs = [];
    while ($attr = $res_variant_attrs->fetch_assoc()) {
        $variant_attrs[] = $attr;
    }
    
    // Immagini della variante
    $query_images = "
        SELECT filename
        FROM product_images
        WHERE id_variant = $variant_id
        ORDER BY priority
    ";
    $res_images = $conn->query($query_images);
    
    $images = [];
    while ($img = $res_images->fetch_assoc()) {
        $images[] = $img;
    }
    
    $variant['attributes'] = $variant_attrs;
    $variant['images'] = $images;
    $variants[] = $variant;
}

echo json_encode([
    "status"     => 1,
    "product"    => $product,
    "attributes" => $attributes,
    "variants"   => $variants,
    "message"    => "informazioni del prodotto"
]);

$conn->close();
?>