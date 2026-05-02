<?php

require_once 'db_connect.php';
require_once 'auth_function.php';

if(isset($_GET['action'])){
    $columns = [
        0 => 'order_number',
        1 => 'reg_no',
        2 => 'customer',
        3 => 'grand_total',
        4 => 'user_name',
        5 => 'order_datetime',
        6 => null
    ];
    
    $limit = $_GET['length'];
    $start = $_GET['start'];
    $order = $columns[$_GET['order'][0]['column']];
    $dir = $_GET['order'][0]['dir'];
    
    $searchValue = $_GET['search']['value'];
    
    // Get total records
    if($_SESSION['user_type'] === 'Admin'){
        $totalRecordsStmt = $pdo->query("SELECT COUNT(*) FROM pos_order");
    }else{
        $totalRecordsStmt = $pdo->query("SELECT COUNT(*) FROM pos_order WHERE cust_id = '".$_SESSION['user_id']."' ");
    }
    $totalRecords = $totalRecordsStmt->fetchColumn();
    
    // Get total filtered records
    if($_SESSION['user_type'] === 'Admin'){
        //$filterQuery = "SELECT COUNT(*) FROM pos_order INNER JOIN pos_user ON pos_order.order_created_by = pos_user.user_id WHERE 1=1";
        $filterQuery = "SELECT COUNT(*) FROM pos_order WHERE 1=1";
    }else{
        $filterQuery = "SELECT COUNT(*) FROM pos_order INNER JOIN tbl_client ON pos_order.order_created_by = tbl_client.id WHERE 1=1 AND pos_order.cust_id = '".$_SESSION['user_id']."' ";

    }
    if (!empty($searchValue)) {
        $filterQuery .= " AND (order_number LIKE '%$searchValue%' OR user_name LIKE '%$searchValue%' OR order_total LIKE '%$searchValue%')";
    }
    $totalFilteredRecordsStmt = $pdo->query($filterQuery);
    $totalFilteredRecords = $totalFilteredRecordsStmt->fetchColumn();
    
    // Fetch data
    if($_SESSION['user_type'] === 'Admin'){
        //$dataQuery = "SELECT * FROM pos_order INNER JOIN pos_user ON pos_order.order_created_by = pos_user.user_id WHERE 1=1";
        $dataQuery = "SELECT * FROM pos_order WHERE 1=1";
    }else{
        $dataQuery = "SELECT * FROM pos_order INNER JOIN tbl_client ON pos_order.order_created_by = tbl_client.id WHERE 1=1 AND pos_order.cust_id = '".$_SESSION['user_id']."' ";
    }
    if (!empty($searchValue)) {
        $dataQuery .= " AND (order_number LIKE '%$searchValue%' OR user_name LIKE '%$searchValue%' OR order_total LIKE '%$searchValue%')";
    }
    $dataQuery .= " ORDER BY $order $dir LIMIT $start, $limit";
    $dataStmt = $pdo->query($dataQuery);
    $data = $dataStmt->fetchAll(PDO::FETCH_ASSOC);
    //print_r($data);
    
    foreach($data as $RowData){
        $NestedArray = array();
        if($RowData['cust_id']==0){
            $Customer = 'Walk-in';
            $UserName = 'Backend';
        }else{
            $Customer = getCustomerDetails($pdo, $RowData['cust_id'])['name'];
            $RegNo = getCustomerDetails($pdo, $RowData['cust_id'])['reg_no'];
            $UserName = 'Self';
        }
        
        $NestedArray['order_id'] = $RowData['order_id'];
        $NestedArray['reg_no'] = $RegNo;
        $NestedArray['customer'] = $Customer;
        $NestedArray['order_number'] = $RowData['order_number'];
        $NestedArray['sub_total'] = $RowData['sub_total'];
        $NestedArray['tax_amount'] = $RowData['tax_amount'];
        $NestedArray['order_total'] = $RowData['order_total'];
        $NestedArray['discount'] = $RowData['discount'];
        $NestedArray['grand_total'] = $RowData['grand_total'];
        $NestedArray['user_name'] = $UserName;
        $NestedArray['order_datetime'] = $RowData['order_datetime'];
        $NestedArray['order_status'] = $RowData['status'];
        $res_data[] = $NestedArray;
    }
    
    $response = [
        "draw"              => intval($_GET['draw']),
        "recordsTotal"      => intval($totalRecords),
        "recordsFiltered"   => intval($totalFilteredRecords),
        "data"              => $res_data
    ];
    
    echo json_encode($response);
}

// Check if category_id is provided in POST data
$input = json_decode(file_get_contents('php://input'), true);
//print_r($input);
if (isset($input['category_id'])) {
    $categoryId = $input['category_id'];
    if($categoryId > 0){
        // Prepare the SQL statement
        $stmt = $pdo->prepare("SELECT * FROM pos_product WHERE category_id = :category_id AND status = '1' ORDER BY product_name ASC");
        $stmt->bindParam(':category_id', $categoryId, PDO::PARAM_INT);
    } else {
        // Prepare the SQL statement
        $stmt = $pdo->prepare("SELECT * FROM pos_product WHERE status = '1' ORDER BY product_name ASC");
    }

    // Execute the statement
    $stmt->execute();

    // Fetch all results
    $products = $stmt->fetchAll(PDO::FETCH_ASSOC);

    // Return results as JSON
    echo json_encode($products);
}

if(isset($input['order_number'])){
    $UpdateOn = date('Y-m-d H:i:s');
    
    $stmt = $pdo->prepare("SELECT `order_number` FROM `pos_order` WHERE `order_number` LIKE '%".date('Ymd')."%' ORDER BY `order_number` DESC");
    
    $stmt->execute();
    $countqu = $stmt->fetchColumn();
    
    if($countqu > 0){        
        $Count = substr($countqu, 9);
        $Count = $Count + 1;

        if(strlen($Count) <= 1){
            $Count = '00'.$Count;
        }else if(strlen($Count) > 1 && strlen($Count) <= 2){
            $Count = '0'.$Count;
        }else{
            $Count = $Count;
        }
    }else{ 
        $Count = '001';
    }
    $order_number = date('Ymd').''.$Count;
    
    // Prepare to insert order into pos_order table
    $stmt = $pdo->prepare("INSERT INTO pos_order (cust_id, cust_type, order_number, sub_total, tax_amount, order_total, discount, grand_total, order_created_by) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)");

    // Bind parameters
    $stmt->execute([
        $input['customerId'],
        $input['cust_type'],
        $order_number,
        $input['sub_total'],
        $input['order_tax'],
        $input['order_total'],
        $input['order_discount'],
        $input['grand_total'],
        $input['order_created_by']
    ]);

    // Get the last inserted order_id
    $order_id = $pdo->lastInsertId();

    // Insert each item into pos_order_item table
    $stmt = $pdo->prepare("INSERT INTO pos_order_item (order_id, product_id, product_qty, product_price) VALUES (?, ?, ?, ?)");

    foreach ($input['items'] as $item) {
        $stmt->execute([
            $order_id,
            $item['product_id'],
            $item['product_qty'],
            $item['product_price']
        ]);
        if($stmt){
            $stock = $pdo->prepare("UPDATE pos_product SET stock = (stock - ?) WHERE product_id = ?");
            $stock->execute([ $item['product_qty'], $item['product_id'] ]);

            if($stock){
                $stocklog = $pdo->prepare("INSERT INTO `log_stock`(`order_id`, `pid`, `qty`, `type`, `create_date`) VALUES (?, ?, ?, ?, ?)");
                $stocklog->execute([ $order_id, $item['product_id'], $item['product_qty'], '0', $UpdateOn]);
            }
        }
    }
    if($stmt){
        $stmt = $pdo->prepare("UPDATE wallet SET balance = (balance - ?), modify_date = ? WHERE cust_id = ? AND cust_type = ?"); 
        $stmt->execute([ $input['grand_total'], $UpdateOn, $input['customerId'], $input['cust_type'] ]);

        $stmt = $pdo->prepare("INSERT INTO `wallet_history`(`order_id`, `cust_id`, `cust_type`, `w_type`, `amount`, `create_date`, `modify_date`, `status`) VALUES (?, ?, ?, ?, ?, ?, ?, ?)");
        // Bind parameters
        $stmt->execute([
            $order_id,
            $input['customerId'],
            $input['cust_type'],
            '0',
            $input['grand_total'],
            $UpdateOn,
            $UpdateOn,
            '1'
        ]);   
    }
    
    // Return success response
    echo json_encode(['success' => true, 'order_number' => $order_number]);
}

if(isset($_POST['id'])){
    // Delete items from pos_order_item table
    $stmt = $pdo->prepare("DELETE FROM pos_order_item WHERE order_id = ?");
    $stmt->execute([$_POST['id']]);

    // Delete the order from pos_order table
    $stmt = $pdo->prepare("DELETE FROM pos_order WHERE order_id = ?");
    $stmt->execute([$_POST['id']]);
    // Return success response
    echo json_encode(['success' => true]);
}

?>