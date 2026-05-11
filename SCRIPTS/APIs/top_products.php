<?php
header('Content-Type: application/json');

require_once 'connection.php';

$products = [];

// Se la connessione è fallita, restituisci array vuoto
if (!$conn || $conn->connect_error) {
    echo json_encode($products);
    exit;
}

$sql = "
    SELECT 
        p.id,
        p.descriz as product_name,
        COALESCE(SUM(od.quantity), 0) as total_sold,
        pv.price,
        pv.discount_percent,
        pi.filename as image_filename
    FROM products p
    LEFT JOIN product_variants pv ON p.id = pv.id_product
    LEFT JOIN product_images pi ON pv.id = pi.id_variant AND pi.priority = 1
    LEFT JOIN order_details od ON pv.id = od.id_variant
    LEFT JOIN orders o ON od.id_order = o.id
    WHERE pv.price IS NOT NULL AND pv.price > 0
    GROUP BY p.id
    ORDER BY total_sold DESC
    LIMIT 4
";

$result = $conn->query($sql);

if ($result && $result->num_rows > 0) {
    while ($row = $result->fetch_assoc()) {
        $final_price = floatval($row['price']) * (1 - floatval($row['discount_percent']) / 100);
        $image_path = !empty($row['image_filename']) 
            ? './IMAGES/DigiShelf/Products/' . htmlspecialchars($row['image_filename'])
            : './IMAGES/DigiShelf/logo.png';
        
        $products[] = [
            'id' => (int)$row['id'],
            'name' => $row['product_name'],
            'total_sold' => (int)$row['total_sold'],
            'price' => floatval($row['price']),
            'discount_percent' => floatval($row['discount_percent']),
            'final_price' => round($final_price, 2),
            'image' => $image_path
        ];
    }
}

echo json_encode($products);

$conn->close();
?>
