<?php

require_once 'db_connect.php';
require_once 'auth_function.php';

// Prepare SQL query to get order values by category
if($_SESSION['user_type'] === 'Admin' || $_SESSION['user_type'] === 'User'){
    $stmt = $pdo->prepare("
    SELECT p.category_id, SUM(oi.product_qty * oi.product_price) as total
    FROM pos_order_item oi
    JOIN pos_product p ON oi.product_id = p.product_id
    GROUP BY p.category_id
    ");
}else{
    $stmt = $pdo->prepare("
    SELECT p.category_id, SUM(oi.product_qty * oi.product_price) as total
    FROM pos_order_item oi
    JOIN pos_product p ON oi.product_id = p.product_id
    GROUP BY p.category_id
    ");    
}
$stmt->execute();
$data = $stmt->fetchAll(PDO::FETCH_ASSOC);

// Prepare data for JSON output
$categories = [];
$totals = [];
foreach ($data as $row) {
$categories[] = getCategoryName($pdo, $row['category_id']);
$totals[] = (float)$row['total'];
}

// Output JSON
echo json_encode(['categories' => $categories, 'totals' => $totals]);

?>