<?php

require_once 'db_connect.php';
require_once 'auth_function.php';

$columns = [
    0 => 'id',
    1 => 'meal_month',
    2 => 'meal_week',
    3 => 'meal_day',
    4 => 'product_id',
    5 => 'create_date',
    6 => 'modify_date',
    7 => 'status'
];

$limit = $_GET['length'];
$start = $_GET['start'];
$order = $columns[$_GET['order'][0]['column']];
$dir = $_GET['order'][0]['dir'];

$searchValue = $_GET['search']['value'];

// Get total records
$totalRecordsStmt = $pdo->query("SELECT COUNT(*) FROM meal_plans");
$totalRecords = $totalRecordsStmt->fetchColumn();

// Get total filtered records
$filterQuery = "SELECT COUNT(*) FROM meal_plans WHERE 1=1";
if (!empty($searchValue)) {
    $filterQuery .= " AND (month LIKE '%$searchValue%')";
}
$totalFilteredRecordsStmt = $pdo->query($filterQuery);
$totalFilteredRecords = $totalFilteredRecordsStmt->fetchColumn();

// Fetch data
$dataQuery = "SELECT * FROM meal_plans WHERE 1=1";
if (!empty($searchValue)) {
    $dataQuery .= " AND (month LIKE '%$searchValue%')";
}
$dataQuery .= " ORDER BY $order $dir LIMIT $start, $limit";
$dataStmt = $pdo->query($dataQuery);
$data = $dataStmt->fetchAll(PDO::FETCH_ASSOC);

foreach($data as $RowData){
    $NestedArray = array();
    $Month = getMonth($pdo, $RowData['meal_month'])['month_name'];
    $Week = getWeek($pdo, $RowData['meal_week']);
    $Products = getProducts($pdo, $RowData['product_id']);

    $NestedArray['id'] = $RowData['id'];
    $NestedArray['meal_month'] = $Month;
    $NestedArray['meal_week'] = $Week;
    $NestedArray['meal_day'] = $RowData['meal_day'];
    $NestedArray['product_id'] = $Products;
    $NestedArray['create_date'] = $RowData['create_date'];
    $NestedArray['modify_date'] = $RowData['modify_date'];
    $NestedArray['status'] = $RowData['status'];
    $res_data[] = $NestedArray;
}

$response = [
    "draw"              => intval($_GET['draw']),
    "recordsTotal"      => intval($totalRecords),
    "recordsFiltered"   => intval($totalFilteredRecords),
    "data"              => $res_data
];

echo json_encode($response);

?>