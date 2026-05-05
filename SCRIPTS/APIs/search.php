<?php
session_start();
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');

require_once './connection.php'; // adatta il path al tuo file di connessione DB

$q          = isset($_GET['q'])         ? trim($_GET['q'])          : '';
$page       = isset($_GET['page'])      ? (int)$_GET['page']        : 1;
$page_size  = isset($_GET['page_size']) ? (int)$_GET['page_size']   : 12;
$price_min  = isset($_GET['price_min']) && $_GET['price_min'] !== '' ? (float)$_GET['price_min'] : null;
$price_max  = isset($_GET['price_max']) && $_GET['price_max'] !== '' ? (float)$_GET['price_max'] : null;
$category   = isset($_GET['category'])  && $_GET['category']  !== '' ? (int)$_GET['category']   : null;
$sort       = isset($_GET['sort'])      ? $_GET['sort']              : 'relevance';

$offset = ($page - 1) * $page_size;

// BASE QUERY
$where  = [];
$params = [];
$types  = '';

if ($q !== '') {
    $where[]  = '(p.descriz LIKE ? OR p.description LIKE ? OR b.descriz LIKE ?)';
    $like     = '%' . $q . '%';
    $params[] = $like;
    $params[] = $like;
    $params[] = $like;
    $types   .= 'sss';
}

if ($category !== null) {
    $where[]  = 'pc.id_category = ?';
    $params[] = $category;
    $types   .= 'i';
}

if ($price_min !== null) {
    $where[]  = 'MIN(pv.price) >= ?';
    $params[] = $price_min;
    $types   .= 'd';
}

if ($price_max !== null) {
    $where[]  = 'MIN(pv.price) <= ?';
    $params[] = $price_max;
    $types   .= 'd';
}

$where_sql = count($where) > 0 ? 'WHERE ' . implode(' AND ', $where) : '';

switch ($sort) {
    case 'price_asc':  $order = 'ORDER BY min_price ASC';  break;
    case 'price_desc': $order = 'ORDER BY min_price DESC'; break;
    case 'newest':     $order = 'ORDER BY p.id DESC';      break;
    default:           $order = 'ORDER BY p.id ASC';       break;
}

// QUERY PRINCIPALE
$sql = "
    SELECT
        p.id,
        p.descriz           AS name,
        p.description,
        b.descriz           AS brand,
        MIN(pv.price)       AS price,
        MIN(pv.discount_percent) AS discount,
        pi.filename         AS image
    FROM products p
    LEFT JOIN brands b              ON b.id = p.id_brand
    LEFT JOIN product_variants pv   ON pv.id_product = p.id
    LEFT JOIN product_categories pc ON pc.id_product = p.id
    LEFT JOIN product_images pi     ON pi.id_variant = (
        SELECT id FROM product_variants
        WHERE id_product = p.id
        ORDER BY id ASC LIMIT 1
    ) AND pi.priority = (
        SELECT MIN(priority) FROM product_images
        WHERE id_variant = pi.id_variant
    )
    $where_sql
    GROUP BY p.id, p.descriz, p.description, b.descriz, pi.filename
    $order
    LIMIT ? OFFSET ?
";

// QUERY CONTEGGIO
$sql_count = "
    SELECT COUNT(DISTINCT p.id) AS total
    FROM products p
    LEFT JOIN brands b              ON b.id = p.id_brand
    LEFT JOIN product_variants pv   ON pv.id_product = p.id
    LEFT JOIN product_categories pc ON pc.id_product = p.id
    $where_sql
";

// ESEGUI COUNT
$stmt_count = $conn->prepare($sql_count);
if (!empty($params)) {
    $stmt_count->bind_param($types, ...$params);
}
$stmt_count->execute();
$total = $stmt_count->get_result()->fetch_assoc()['total'];

// ESEGUI PRODOTTI
$params[] = $page_size;
$params[] = $offset;
$types   .= 'ii';

$stmt = $conn->prepare($sql);
$stmt->bind_param($types, ...$params);
$stmt->execute();
$result = $stmt->get_result();

$products = [];
while ($row = $result->fetch_assoc()) {
    $products[] = [
        'id'          => $row['id'],
        'name'        => $row['name'],
        'description' => $row['description'],
        'brand'       => $row['brand'],
        'price'       => $row['price'],
        'discount'    => $row['discount'],
        'image'       => $row['image'] ? '../IMAGES/Products/' . $row['image'] : null,
    ];
}

echo json_encode([
    'products' => $products,
    'total'    => (int)$total,
    'page'     => $page,
    'page_size'=> $page_size,
]);

$conn->close();
?>