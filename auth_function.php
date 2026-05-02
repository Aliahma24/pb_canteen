<?php

session_start();

date_default_timezone_set('Asia/Dubai');

function checkAdminLogin() {
    if (!isset($_SESSION['user_type']) || $_SESSION['user_type'] !== 'Admin') {
        header('Location: index.php');
        exit;
    } 
}

function redirectIfLoggedIn() {
    if(isset($_SESSION['user_logged_in'])){
        header('Location: dashboard.php');
    }
}

function checkAdminOrUserLogin(){
    if (!isset($_SESSION['user_logged_in'])) {
        header('Location: index.php');
        exit;
    }
}

function getConfigData($pdo){
    $stmt = $pdo->query('SELECT * FROM pos_configuration');
    $stmt->execute();
    $data = $stmt->fetchAll(PDO::FETCH_ASSOC)[0];
    return $data;
}

function getCategoryName($pdo, $category_id){
    $stmt = $pdo->query('SELECT category_name FROM pos_category WHERE category_id = "'.$category_id.'"');
    $stmt->execute();
    return $stmt->fetchColumn();
}

function getCustomerDetails($pdo, $cust_id){
    $stmt = $pdo->query('SELECT * FROM tbl_client WHERE id = "'.$cust_id.'"');
    $stmt->execute();
    $data = $stmt->fetchAll(PDO::FETCH_ASSOC)[0];
    return $data;
}

function getTeacherDetails($pdo, $cust_id){
    $stmt = $pdo->query('SELECT * FROM teacher WHERE id = "'.$cust_id.'"');
    $stmt->execute();
    $data = $stmt->fetchAll(PDO::FETCH_ASSOC)[0];
    return $data;
}

function getCustomerWallet($pdo, $cust_id, $cust_type){
    $stmt = $pdo->query("SELECT `balance` FROM `wallet` WHERE `cust_id` = '".$cust_id."' AND `cust_type` = '".$cust_type."' ");
    $stmt->execute();
    $data = $stmt->fetchAll(PDO::FETCH_ASSOC)[0];
    return $data;
}

function getProductDetails($pdo, $pid){
    $stmt = $pdo->query('SELECT * FROM pos_product WHERE product_id = "'.$pid.'"');
    $stmt->execute();
    $data = $stmt->fetchAll(PDO::FETCH_ASSOC)[0];
    return $data;
}

function getOrderDetails($pdo, $oid){
    $stmt = $pdo->query('SELECT * FROM pos_order WHERE order_id = "'.$oid.'"');
    $stmt->execute();
    $data = $stmt->fetchAll(PDO::FETCH_ASSOC)[0];
    return $data;
}

function getProducts($pdo, $products){
    $Name = array();
    $stmt = $pdo->query('SELECT * FROM pos_product WHERE product_id IN ('.$products.')');
    $stmt->execute();
    //$data = $stmt->fetchAll(PDO::FETCH_ASSOC)[0];
    $data = $stmt->fetchAll(PDO::FETCH_ASSOC);
    foreach($data as $Row){
        $Name[] = $Row['product_name'];
    }
    $NameData = implode(', ', $Name);
    return $NameData;
}

function getMonth($pdo, $id){
    $stmt = $pdo->query('SELECT * FROM months WHERE month_id = "'.$id.'"');
    $stmt->execute();
    $data = $stmt->fetchAll(PDO::FETCH_ASSOC)[0];
    return $data;
}

function getWeek($pdo, $id){
    if($id=='1'){
        $data = 'First';
    }else if($id=='2'){
        $data = 'Second';
    }else if($id=='3'){
        $data = 'Third';
    }else if($id=='4'){
        $data = 'Fourth';
    }else if($id=='5'){
        $data = 'Fifth';
    }else{
        $data = $id;
    }
    return $data;
}

?>