
<?php

require_once 'db_connect.php';
require_once 'auth_function.php';

//checkAdminLogin();

include('header.php');
?>

<h1 class="mt-4">Wallet History</h1>
<ol class="breadcrumb mb-4">
    <li class="breadcrumb-item"><a href="dashboard.php">Dashboard</a></li>
    <li class="breadcrumb-item active">Wallet History</li>
</ol>

<div class="card">
    <div class="card-header">
        <div class="row">
            <div class="col col-md-6"><b>Wallet History</b></div>
            <div class="col col-md-6">
            </div>
        </div>
    </div>
    <div class="card-body">
        <table id="WalletTable" class="table table-bordered">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Order Number</th>
                    <th>Customer Name</th>
                    <th>Customer Type</th>
                    <th>Amount</th>
                    <th>Type</th>
                    <th>Create Date</th>
                    <th>Modify Date</th>
                    <th>Status</th>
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
        "order": [[6, 'desc']],
        "ajax": {
            "url": "wallet_history_ajax.php",
            "type": "GET"
        },
        "columns": [
            { "data": "id" },
            { "data": "order_number" },
            { "data": "customer" },
            { "data": "CustomerType" },
            { "data": "amount" },
            { 
                "data" : null,
                "render" : function(data, type, row){
                    if(row.type === '1'){
                        return `<span class="badge bg-success">Add</span>`;
                    } else {
                        return `<span class="badge bg-danger">Deduct</span>`;
                    }
                } 
            },
            { "data": "create_date" },
            { "data": "modify_date" },
            { 
                "data" : null,
                "render" : function(data, type, row){
                    if(row.status === '1'){
                        return `<span class="badge bg-success">Paid</span>`;
                    } else {
                        return `<span class="badge bg-warning">Refunded</span>`;
                    }
                } 
            }
        ]
    });
});
</script>