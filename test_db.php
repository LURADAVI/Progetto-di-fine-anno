<?php
header('Content-Type: text/plain');

echo "=== TEST CONNESSIONE DATABASE ===\n\n";

// Test 1: Verifica connessione
echo "1. Provo a connettermi a MySQL...\n";
$conn = @new mysqli("localhost", "root", "", "ecommerce_site", 3306);

if ($conn->connect_error) {
    echo "❌ ERRORE CONNESSIONE: " . $conn->connect_error . "\n";
    die();
}
echo "✓ Connesso!\n\n";

// Test 2: Conta prodotti
echo "2. Conto i prodotti...\n";
$result = $conn->query("SELECT COUNT(*) as cnt FROM products");
if (!$result) {
    echo "❌ ERRORE QUERY: " . $conn->error . "\n";
    die();
}
$row = $result->fetch_assoc();
echo "✓ Prodotti nel DB: " . $row['cnt'] . "\n\n";

// Test 3: Conta varianti con prezzo
echo "3. Conto varianti con prezzo > 0...\n";
$result = $conn->query("SELECT COUNT(*) as cnt FROM product_variants WHERE price > 0");
$row = $result->fetch_assoc();
echo "✓ Varianti con prezzo: " . $row['cnt'] . "\n\n";

// Test 4: Mostra i 4 top prodotti con la query esatta
echo "4. Eseguo la query top_products...\n";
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
if (!$result) {
    echo "❌ ERRORE QUERY: " . $conn->error . "\n";
    die();
}

echo "✓ Risultati: " . $result->num_rows . " righe\n\n";

if ($result->num_rows > 0) {
    echo "Dati restituiti:\n";
    while ($row = $result->fetch_assoc()) {
        echo "  - ID: " . $row['id'] . ", Nome: " . $row['product_name'] . ", Venduti: " . $row['total_sold'] . ", Prezzo: " . $row['price'] . "\n";
    }
} else {
    echo "⚠️  Nessun prodotto trovato!\n";
}

$conn->close();
?>
