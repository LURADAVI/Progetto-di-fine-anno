<?php
header('Content-Type: application/json');

require_once 'connection.php';

$sql = "
    SELECT 
        p.id,
        p.descriz as product_name,
        SUM(od.quantity) as total_sold,
        MIN(pv.price) as price,
        MIN(pv.discount_percent) as discount_percent
    FROM products p
    JOIN product_variants pv ON p.id = pv.id_product
    JOIN order_details od ON pv.id = od.id_variant
    JOIN orders o ON od.id_order = o.id
    WHERE o.created_at >= DATE_SUB(NOW(), INTERVAL 1 MONTH)
    GROUP BY p.id
    ORDER BY total_sold DESC
    LIMIT 4
";

$result = $conn->query($sql);
$products = [];

if ($result && $result->num_rows > 0) {
    while ($row = $result->fetch_assoc()) {
        $final_price = $row['price'] * (1 - $row['discount_percent'] / 100);
        $products[] = [
            'id' => (int)$row['id'],
            'name' => $row['product_name'],
            'total_sold' => (int)$row['total_sold'],
            'price' => (float)$row['price'],
            'discount_percent' => (float)$row['discount_percent'],
            'final_price' => round($final_price, 2)
        ];
    }
}
else{
    echo json_encode(["status"=>0,"message"=>"non sono presenti prodotti"]);
    exit();
}

echo json_encode($products);
$conn->close();
