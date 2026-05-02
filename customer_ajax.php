<?php

require_once 'db_connect.php';
require_once 'auth_function.php';

$columns = [
    0 => 'id',
    1 => 'reg_no',
    1 => 'name',
    2 => 'gender',
    3 => 'mob_no',
    4 => 'grade',
    4 => 'section',
    5 => 'department',
    6 => 'designation',
    7 => 'type',
    8 => 'create_date'
];

$limit = $_GET['length'];
$start = $_GET['start'];
$order = $columns[$_GET['order'][0]['column']];
$dir = $_GET['order'][0]['dir'];

$searchValue = $_GET['search']['value'];

// Get total records
$totalRecordsStmt = $pdo->query("SELECT COUNT(*) FROM tbl_client");
$totalRecords = $totalRecordsStmt->fetchColumn();

// Get total filtered records
$filterQuery = "SELECT COUNT(*) FROM tbl_client WHERE 1=1";
if (!empty($searchValue)) {
    $filterQuery .= " AND (name LIKE '%$searchValue%' OR mob_no LIKE '%$searchValue%' OR grade LIKE '%$searchValue%' OR address LIKE '%$searchValue%')";
}
$totalFilteredRecordsStmt = $pdo->query($filterQuery);
$totalFilteredRecords = $totalFilteredRecordsStmt->fetchColumn();

// Fetch data
$dataQuery = "SELECT * FROM tbl_client WHERE 1=1";
if (!empty($searchValue)) {
    $dataQuery .= " AND (name LIKE '%$searchValue%' OR mob_no LIKE '%$searchValue%' OR grade LIKE '%$searchValue%' OR address LIKE '%$searchValue%')";
}
$dataQuery .= " ORDER BY $order $dir LIMIT $start, $limit";
$dataStmt = $pdo->query($dataQuery);
$data = $dataStmt->fetchAll(PDO::FETCH_ASSOC);

foreach($data as $RowData){
    $NestedArray = array();
    if($RowData['type']=='1'){
        $Type = 'Student';
    }else{
        $Type = 'Teacher';
    }

    $NestedArray['id'] = $RowData['id'];
    $NestedArray['reg_no'] = $RowData['reg_no'];
    $NestedArray['name'] = $RowData['name'];
    $NestedArray['gender'] = $RowData['gender'];
    $NestedArray['mob_no'] = $RowData['mob_no'];
    $NestedArray['grade'] = $RowData['grade'];
    $NestedArray['section'] = $RowData['section'];
    $NestedArray['department'] = $RowData['department'];
    $NestedArray['designation'] = $RowData['designation'];
    $NestedArray['type'] = $Type;
    $NestedArray['create_date'] = $RowData['create_date'];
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