<?php

require_once 'db_connect.php';
require_once 'auth_function.php';

$columns = [
    0 => 'id',
    1 => 'order_id',
    2 => 'cust_id',
    3 => 'cust_type',
    4 => 'amount',
    5 => 'w_type',
    6 => 'create_date',
    7 => 'modify_date',
    8 => 'status'
];

$limit = $_GET['length'];
$start = $_GET['start'];
$order = $columns[$_GET['order'][0]['column']];
$dir = $_GET['order'][0]['dir'];

$searchValue = $_GET['search']['value'];

if($_SESSION['user_type'] === 'Admin'){
    // Get total records
    $totalRecordsStmt = $pdo->query("SELECT COUNT(*) FROM wallet_history WHERE payment_status != '0'");
}else if($_SESSION['user_type'] == '1' || $_SESSION['user_type'] == '2'){
    // Get total records
    $totalRecordsStmt = $pdo->query("SELECT COUNT(*) FROM wallet_history WHERE cust_id = '".$_SESSION['user_id']."' AND cust_type = '".$_SESSION['user_type']."' AND payment_status != '0'");    
}
$totalRecords = $totalRecordsStmt->fetchColumn();

if($_SESSION['user_type'] === 'Admin'){
    // Get total filtered records
    $filterQuery = "SELECT COUNT(*) FROM wallet_history WHERE 1=1 AND payment_status != '0'";
}else if($_SESSION['user_type'] == '1' || $_SESSION['user_type'] == '2'){
    $filterQuery = "SELECT COUNT(*) FROM wallet_history WHERE 1=1 AND cust_id = '".$_SESSION['user_id']."' AND cust_type = '".$_SESSION['user_type']."' AND payment_status != '0'";
}
if (!empty($searchValue)) {
    $filterQuery .= " AND (amount LIKE '%$searchValue%')";
}
$totalFilteredRecordsStmt = $pdo->query($filterQuery);
$totalFilteredRecords = $totalFilteredRecordsStmt->fetchColumn();

// Fetch data
if($_SESSION['user_type'] === 'Admin'){
    $dataQuery = "SELECT * FROM wallet_history WHERE 1=1 AND payment_status != '0'";
} else if($_SESSION['user_type'] == '1' || $_SESSION['user_type'] == '2'){
    $dataQuery = "SELECT * FROM wallet_history WHERE 1=1 AND cust_id = '".$_SESSION['user_id']."' AND cust_type = '".$_SESSION['user_type']."' AND payment_status != '0' ";
}
if (!empty($searchValue)) {
    $dataQuery .= " AND (amount LIKE '%$searchValue%')";
}
$dataQuery .= " ORDER BY $order $dir LIMIT $start, $limit";
$dataStmt = $pdo->query($dataQuery);
$data = $dataStmt->fetchAll(PDO::FETCH_ASSOC);

foreach($data as $RowData){
    $NestedArray = array();
    if($RowData['cust_type']=='1'){
        $CustomerType = 'Student';
    }else{
        $CustomerType = 'Teacher';
    }
    
    if($RowData['order_id']=='0'){
        $OrderNumber = 'NA';
    }else{
        $OrderNumber = getOrderDetails($pdo, $RowData['order_id'])['order_number'];
    }
    $Customer = getCustomerDetails($pdo, $RowData['cust_id'])['name'];

    $NestedArray['id'] = $RowData['id'];
    $NestedArray['order_number'] = $OrderNumber;
    $NestedArray['customer'] = $Customer;
    $NestedArray['CustomerType'] = $CustomerType;
    $NestedArray['amount'] = $RowData['amount'];
    $NestedArray['type'] = $RowData['w_type'];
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