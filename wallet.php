
<?php

require_once 'db_connect.php';
require_once 'auth_function.php';

//checkAdminLogin();

include('header.php');
?>

<h1 class="mt-4">Wallet Details</h1>
<ol class="breadcrumb mb-4">
    <li class="breadcrumb-item"><a href="dashboard.php">Dashboard</a></li>
    <li class="breadcrumb-item active">Wallet Details</li>
</ol>

<div class="card">
    <div class="card-header">
        <div class="row">
            <div class="col col-md-6"><b>Wallet Details</b></div>
            <div class="col col-md-6">
                <?php if($_SESSION['user_type'] === 'Admin' || $_SESSION['user_type'] === 'User'){?>
                <a href="add_wallet.php" class="btn btn-success btn-sm float-end">Add</a>
                <?php }else{?>
                <a href="wallet_recharge.php" class="btn btn-success btn-sm float-end">Recharge</a>
                <?php }?>
            </div>
        </div>
    </div>
    <div class="card-body">
        <table id="WalletTable" class="table table-bordered">
            <thead>
                <tr>
                    <th>ID</th>
                    <!--th>Reg. No / Emp. Code</th-->
                    <th>Customer Name</th>
                    <th>Balance</th>
                    <th>Create Date</th>
                    <th>Modify Date</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>
        </table>
    </div>
</div>

<?php
include('footer.php');
?>

<script>
$(document).ready(function() {
    $('#WalletTable').DataTable({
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
    });
});
</script>