<?php

require_once 'db_connect.php';
require_once 'auth_function.php';

$columns = [
    0 => 'id',
    1 => 'cust_id',
    2 => 'balance',
    3 => 'create_date',
    4 => 'modify_date',
    5 => 'status'
];

$limit = $_GET['length'];
$start = $_GET['start'];
$order = $columns[$_GET['order'][0]['column']];
$dir = $_GET['order'][0]['dir'];

$searchValue = $_GET['search']['value'];

if($_SESSION['user_type'] === 'Admin'){
    // Get total records
    $totalRecordsStmt = $pdo->query("SELECT COUNT(*) FROM wallet");
}else if($_SESSION['user_type'] == '1' || $_SESSION['user_type'] == '2'){
    // Get total records
    $totalRecordsStmt = $pdo->query("SELECT COUNT(*) FROM wallet WHERE cust_id = '".$_SESSION['user_id']."' AND cust_type = '".$_SESSION['user_type']."'");    
}
$totalRecords = $totalRecordsStmt->fetchColumn();

if($_SESSION['user_type'] === 'Admin'){
    // Get total filtered records
    $filterQuery = "SELECT COUNT(*) FROM wallet WHERE 1=1";
}else if($_SESSION['user_type'] == '1' || $_SESSION['user_type'] == '2'){
    $filterQuery = "SELECT COUNT(*) FROM wallet WHERE 1=1 AND cust_id = '".$_SESSION['user_id']."' AND cust_type = '".$_SESSION['user_type']."'";
}
if (!empty($searchValue)) {
    $filterQuery .= " AND (balance LIKE '%$searchValue%')";
}
$totalFilteredRecordsStmt = $pdo->query($filterQuery);
$totalFilteredRecords = $totalFilteredRecordsStmt->fetchColumn();

// Fetch data
if($_SESSION['user_type'] === 'Admin'){
    $dataQuery = "SELECT * FROM wallet WHERE 1=1";
} else if($_SESSION['user_type'] == '1' || $_SESSION['user_type'] == '2'){
    $dataQuery = "SELECT * FROM wallet WHERE 1=1  AND cust_id = '".$_SESSION['user_id']."' AND cust_type = '".$_SESSION['user_type']."'";
}
if (!empty($searchValue)) {
    $dataQuery .= " AND (balance LIKE '%$searchValue%')";
}
$dataQuery .= " ORDER BY $order $dir LIMIT $start, $limit";
$dataStmt = $pdo->query($dataQuery);
$data = $dataStmt->fetchAll(PDO::FETCH_ASSOC);

foreach($data as $RowData){
    $NestedArray = array();
    if($RowData['cust_id']==0){
        $Customer = 'Walk-in';
        $RegNo = '';
    }else{
        $Customer = getCustomerDetails($pdo, $RowData['cust_id'])['name'];
        $RegNo = getCustomerDetails($pdo, $RowData['cust_id'])['reg_no'];
    }

    $NestedArray['id'] = $RowData['id'];
    //$NestedArray['reg_no'] = $RegNo;
    $NestedArray['customer'] = $Customer;
    $NestedArray['balance'] = $RowData['balance'];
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