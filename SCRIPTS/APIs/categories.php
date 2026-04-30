<?php
header('Content-Type: application/json');

require_once 'connection.php';

$sql = "SELECT id, descriz FROM categories ORDER BY descriz";
$result = $conn->query($sql);

$categories = [];

if ($result && $result->num_rows > 0) {
    while ($row = $result->fetch_assoc()) {
        $categories[] = [
            'id' => $row['id'],
            'name' => $row['descriz']
        ];
    }
}

echo json_encode($categories);

$conn->close();