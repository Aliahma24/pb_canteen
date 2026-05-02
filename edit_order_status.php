<?php

require_once 'db_connect.php';
require_once 'auth_function.php';

//checkAdminLogin();

$order_id = $_GET['id'] ?? '';
$order_number = '';
$order_status = '1';
$message = '';

/* Fetch the current category data */
if (!empty($order_id)) {
    $stmt = $pdo->prepare("SELECT * FROM pos_order WHERE order_id = '".$order_id."' ");
    $stmt->execute();
    $OrderStatus = $stmt->fetch(PDO::FETCH_ASSOC);

    if ($OrderStatus) {
        $order_number = $OrderStatus['order_number'];
        $order_amount = $OrderStatus['grand_total'];
        $order_date = $OrderStatus['order_datetime'];
        $order_status = $OrderStatus['status'];
        $cust_id = $OrderStatus['cust_id'];
        $cust_type = $OrderStatus['cust_type'];
    } else {
        $message = 'Order not found.';
    }
}

/* Handle form submission */
if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $order_status = $_POST['order_status'];
    $order_id = $_POST['order_id'];
    $order_amount = $_POST['order_amount'];
    $cust_id = $_POST['cust_id'];
    $cust_type = $_POST['cust_type'];
    
    /* Update the database */
    $stmt = $pdo->prepare("UPDATE pos_order SET status = '".$order_status."' WHERE order_id = '".$order_id."' ");
    $stmt->execute();
    if($stmt){
        /* Wallet update when Order is Cancelled */
        if($order_status == '0'){
            $stmt = $pdo->prepare("UPDATE `wallet` SET `balance` = (`balance` + '".$order_amount."') WHERE `cust_id` = '".$cust_id."' AND `cust_type` = '".$cust_type."' ");
            $stmt->execute();

            $stmt = $pdo->prepare("UPDATE `wallet_history` SET `status` = '0' WHERE `order_id` = '".$order_id."' ");
            $stmt->execute();                                
        }

        echo "<script>alert('Successfully updated!');<script>";
        header('location:order.php');        
    }else{
        echo "<script>alert('Not successfully updated!');<script>";
    }    
}

include('header.php');
?>

<h1 class="mt-4">Edit Order Status</h1>
<ol class="breadcrumb mb-4">
    <li class="breadcrumb-item"><a href="dashboard.php">Dashboard</a></li>
    <li class="breadcrumb-item"><a href="order.php">Order History</a></li>
    <li class="breadcrumb-item active">Edit Order Status</li>
</ol>

<div class="row">
    <div class="col-md-4">
        <?php
        if(isset($message) && $message !== ''){
            echo '
            <div class="alert alert-danger">
            '.$message.'
            </div>
            ';
        }
        ?>
        <div class="card">
            <div class="card-header">Edit Order Status</div>
            <div class="card-body">
            <form method="post" action="edit_order_status.php?id=<?php echo htmlspecialchars($order_id); ?>">
                <div class="mb-3">
                    <label>Order Number: <?=$order_number;?></label>
                    <label>Order Amount: <?=$order_amount;?></label>
                    <label>Order Date: <?=$order_date;?></label>
                </div>
                <div class="mb-3">
                    <label for="category_status">Order Status</label>
                    <select id="order_status" name="order_status" class="form-select">
                        <option value="1" <?php if ($order_status == '1') echo 'selected'; ?>>Pending</option>
                        <option value="2" <?php if ($order_status == '2') echo 'selected'; ?>>Process</option>
                        <option value="3" <?php if ($order_status == '3') echo 'selected'; ?>>Complete</option>
                        <option value="0" <?php if ($order_status == '0') echo 'selected'; ?>>Cancel</option>
                    </select>
                </div>
                <input type="hidden" name="order_id" value="<?= $order_id; ?>">
                <input type="hidden" name="order_amount" value="<?= $order_amount;?>">
                <input type="hidden" name="cust_id" value="<?= $cust_id;?>">
                <input type="hidden" name="cust_type" value="<?= $cust_type;?>">
                <input type="submit" value="Update Status" onclick="return confirm('Are you sure want to update this order?');" class="btn btn-primary">
            </form>
        </div>
    </div>
</div>

<?php
include('footer.php');
?>