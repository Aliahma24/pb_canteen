<?php

require_once 'db_connect.php';
require_once 'auth_function.php';

checkAdminLogin();

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $customer = trim($_POST['customer']);
    $cust_type = getCustomerDetails($pdo, $customer)['type'];
    $wallet = trim($_POST['wallet']);
    $UpdatedOn = date('Y-m-d H:i:s');
    
    // Validate inputs
    if (empty($customer)) {
        $message = 'Customer name is required.';
    } else {
        // Check if Category already exists
        $stmt = $pdo->prepare("SELECT COUNT(*) FROM wallet WHERE cust_id = ?");
        $stmt->execute([ $customer]);
        $count = $stmt->fetchColumn();

        if ($count > 0) {
            $message = 'Customer with this name already exists.';
        } else {
            // Insert into database
            try {
                $stmt = $pdo->prepare("INSERT INTO wallet (cust_id, cust_type, balance, create_date, modify_date, status) VALUES (?, ?, ?, ?, ?, ?)");
                $stmt->execute([ $customer, $cust_type, $wallet, $UpdatedOn, $UpdatedOn, '1']);
                header('location:wallet.php');
            } catch (PDOException $e) {
                $message = 'Database error: ' . $e->getMessage();
            }
        }
    }
}

include('header.php');
?>

<h1 class="mt-4">Add Wallet</h1>
<ol class="breadcrumb mb-4">
    <li class="breadcrumb-item"><a href="dashboard.php">Dashboard</a></li>
    <li class="breadcrumb-item"><a href="wallet.php">Wallet History</a></li>
    <li class="breadcrumb-item active">Add Wallet</li>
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
            <div class="card-header">Add Wallet</div>
            <div class="card-body">
            <form method="post" action="add_wallet.php">
                <div class="mb-3">
                    <label for="customer">Customer</label>
                    <select id="customer" name="customer" class="form-select" required>
                        <option value="">Please select Customer</option>
                        <?php
                            $c = "SELECT * FROM `tbl_client` WHERE `delete_status` = 0 ORDER BY `reg_no` ASC"; 
                            $Query = $pdo->query($c);
                            $Row = $Query->fetchAll(PDO::FETCH_ASSOC);
                            foreach($Row as $row){
                        ?>
                        <option value="<?= $row['id'];?>"><?= $row['reg_no'].' | '.$row['name'];?></option>
                        <?php }?>
                    </select>
                </div>
                <div class="mb-3">
                    <label for="wallet">Wallet</label>
                    <input type="text" id="wallet" name="wallet" class="form-control">
                </div>
                <input type="submit" value="Add Wallet" class="btn btn-primary">
            </form>
        </div>
    </div>
</div>

<?php
include('footer.php');
?>