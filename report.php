<?php

require_once 'db_connect.php';
require_once 'auth_function.php';

checkAdminLogin();

include('header.php');

    if(!empty($_GET['customer'])){
        $Customer = $_GET['customer'];
        $CustQuery = " AND `cust_id` = '".$Customer."' ";
    }else{
        $CustQuery = '';
    }
    if(!empty($_GET['status']) || $_GET['status']=='0'){
        $Status = $_GET['status'];
        $OrderStatusQuery = " AND `status` = '".$Status."' ";
    }else{
        $Status = '';
        $OrderStatusQuery = '';
    }

    if(isset($_GET['from_date'])){
        $FromDate = date('Y-m-d', strtotime($_GET['from_date']));
        //$QFromDate = date('Y-m-d', strtotime($FromDate . '-1 day'));
    }else{
        $FromDate = date('Y-m-01');
    }
    if(isset($_GET['to_date'])){
        $ToDate = date('Y-m-d', strtotime($_GET['to_date']));
        $QToDate = date('Y-m-d', strtotime($ToDate . '+1 day'));
    }else{
        $ToDate = date('Y-m-d');
        //$ToDate = date("Y-m-t", strtotime($ToDate));
        $QToDate = $ToDate;
    }


?>

<h1 class="mt-4">Order Report Details</h1>
<ol class="breadcrumb mb-4">
    <li class="breadcrumb-item"><a href="dashboard.php">Dashboard</a></li>
    <li class="breadcrumb-item active">Order Report Details</li>
</ol>

<div class="card">
    <div class="card-header">
        <form action="report.php" method="get" name="report_form">
        <div class="row">            
            <div class="col col-md-4">
                Select Customer
                <select name="customer" id="customer" class="form-select">
                    <option value="">Please select Customer</option>
                    <?php
                        $c = "SELECT * FROM `tbl_client` WHERE `delete_status` = 0 ORDER BY `reg_no` ASC"; 
                        $Query = $pdo->query($c);
                        $Row = $Query->fetchAll(PDO::FETCH_ASSOC);
                        foreach($Row as $row){
                    ?>
                    <option value="<?= $row['id'];?>" <?php if($Customer==$row['id'])echo 'selected';?>><?= $row['reg_no'].' | '.$row['name'];?></option>
                    <?php }?>
                </select>
            </div>
            <div class="col col-md-2">From Date<sup style="color:#f00;font-size:18px;">*</sup><input type="date" name="from_date" id="from_date" value="<?= $FromDate;?>" class="form-control" /></div>
            <div class="col col-md-2">To Date<sup style="color:#f00;font-size:18px;">*</sup><input type="date" name="to_date" id="to_date" value="<?= $ToDate;?>" class="form-control" /></div>
            <div class="col col-md-2">Status
                <select class="form-select" name="status" id="status">
                    <option value="">All</option>
                    <option value="1" <?php if($Status=='1')echo 'selected';?>>Pending</option>
                    <option value="2" <?php if($Status=='2')echo 'selected';?>>Processing</option>
                    <option value="3" <?php if($Status=='3')echo 'selected';?>>Completed</option>
                    <option value="0" <?php if($Status=='0')echo 'selected';?>>Cancelled</option>
                </select>
            </div>
            
            <div class="col col-md-2"><input type="submit" name="submit" id="submit" class="btn btn-primary" style="margin-top: 13%;" /></div>
            
        </div>
        </form>
        <?php
        
        $Query = "SELECT * FROM `pos_order` WHERE `order_datetime` >= '".$FromDate."' AND `order_datetime` <= '".$QToDate."'";
        $Query .= $CustQuery .''.$OrderStatusQuery;
        $Query .= " ORDER BY `order_id` DESC";
        
        $Query1 = "SELECT SUM(`grand_total`) AS `TAmount`, COUNT(`order_id`) AS `TCount` FROM `pos_order` WHERE `order_datetime` >= '".$FromDate."' AND `order_datetime` <= '".$QToDate."'";
        $Query1 .= $CustQuery .''.$OrderStatusQuery;
        
        $dataStmt = $pdo->query($Query);
        $data = $dataStmt->fetchAll(PDO::FETCH_ASSOC);    
        
        $TRow = $pdo->query($Query1);
        $TRow = $TRow->fetch(PDO::FETCH_ASSOC);    
        $TotalAMount = $TRow['TAmount'];
        $TotalOrders = $TRow['TCount'];
        ?>
    </div>
    <div class="card-body">
        <div class="row">
            <div class="col-md-6">
                <span style="font-size:20px;font-weight:bold;color:#f00;">Total Sales: <?= $TotalAMount;?></span>
            </div>
            <div class="col-md-6">
                <span style="font-size:20px;font-weight:bold;color:#f00;">Total Orders: <?= $TotalOrders;?></span>
            </div>
        </div>
        <br />
        <table id="WalletTable" class="table table-bordered">
            <thead>
                <tr>
                    <th>Order Number</th>
                    <th>Reg. No / Emp. Code</th>
                    <th>Customer Name</th>
                    <th>Total Amount</th>
                    <th>Create Date</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <?php foreach($data as $RowData){
                    if($RowData['cust_id']==0){
                        $CustomerName = 'Walk-in';
                        $RegNo = '';
                    }else{
                        $CustomerName = getCustomerDetails($pdo, $RowData['cust_id'])['name'];
                        $RegNo = getCustomerDetails($pdo, $RowData['cust_id'])['reg_no'];
                    }
                
                ?>
                <tr>
                    <td><?= $RowData['order_number'];?></td>
                    <td><?= $RegNo;?></td>
                    <td><?= $CustomerName;?></td>
                    <td><?= $RowData['grand_total'];?></td>
                    <td><?= $RowData['order_datetime'];?></td>
                    <td>
                    <?php 
                         if($RowData['status']=='0'){
                             echo '<button type="button" class="btn btn-danger btn-sm">Cancelled</button>';
                         }else if($RowData['status']=='2'){
                             echo '<button type="button" class="btn btn-warning btn-sm">Processing</button>';
                         }else if($RowData['status']=='3'){
                             echo '<button type="button" class="btn btn-info btn-sm">Completed</button>';
                         }else{
                             echo '<button type="button" class="btn btn-success btn-sm">Pending</button>';
                         }                         
                    ?>
                    </td>
                </tr>
                <?php }?>
            </tbody>
        </table>
    </div>
</div>

<?php
include('footer.php');
?>

<script>
$(document).ready(function() {
    /*$('#WalletTable').DataTable({
        "processing": true,
        "serverSide": true,
        "order": [[4, 'desc']],
        "ajax": {
            "url": "wallet_ajax.php",
            "type": "GET"
        },
        "columns": [
            { "data": "id" },
            //{ "data": "reg_no" },
            { "data": "customer" },
            { "data": "balance" },
            { "data": "create_date" },
            { "data": "modify_date" },
            { 
                "data" : null,
                "render" : function(data, type, row){
                    if(row.status === '1'){
                        return `<span class="badge bg-success">Active</span>`;
                    } else {
                        return `<span class="badge bg-danger">Inactive</span>`;
                    }
                } 
            },
            { 
                "data" : null,
                "render" : function(data, type, row){                    
                    return `
                    <div class="text-center">
                        <a href="wallet_recharge.php?cust_id=${row.id}" class="btn btn-primary btn-sm">Recharge</a>
                    </div>`;
                } 
            }
        ]
    });*/
});
</script>