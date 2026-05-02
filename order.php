<?php

require_once 'db_connect.php';
require_once 'auth_function.php';

checkAdminOrUserLogin();

$confData = getConfigData($pdo);

include('header.php');
?>

<h1 class="mt-4">Order Management</h1>
<ol class="breadcrumb mb-4">
    <li class="breadcrumb-item"><a href="dashboard.php">Dashboard</a></li>
    <li class="breadcrumb-item active">Order Management</li>
</ol>

<div class="card">
    <div class="card-header">
        <div class="row">
            <div class="col col-md-6"><b>Order List</b></div>
            <div class="col col-md-6">
                <a href="add_order.php" class="btn btn-success btn-sm float-end">Add</a>
            </div>
        </div>
    </div>
    <div class="card-body">
        <table id="orderTable" class="table table-bordered">
            <thead>
                <tr>
                    <th>Order Number</th>
                    <th>Reg. No / Emp. Code</th>
                    <th>Customer</th>
                    <th>Total Amount</th>
                    <th>Created By</th>                    
                    <th>Date Time</th>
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
    
    $('#orderTable').DataTable({
        "processing": true,
        "serverSide": true,
        "order": [[5, 'desc']],
        "ajax": {
            "url": "order_ajax.php?action=get",
            "type": "GET"
        },
        "columns": [
            { "data": "order_number" },
            { "data": "reg_no" },
            { "data": "customer" },
            { "data": "grand_total" },
            { "data": "user_name" },
            { "data": "order_datetime" },
            {
                "data" : null,
                "render" : function(data, type, row){
                    if(row.order_status=='0'){
                        return `
                        <div class="text-center">
                            <button type="button" class="btn btn-danger btn-sm btn_delete" data-id="${row.order_id}">Cancelled</button>
                        </div>`;
                    }else if(row.order_status=='2'){
                        return `
                        <div class="text-center">
                            <button type="button" class="btn btn-warning btn-sm btn_delete" data-id="${row.order_id}">Processing</button>
                        </div>`;                        
                    }else if(row.order_status=='3'){
                        return `
                        <div class="text-center">
                            <button type="button" class="btn btn-info btn-sm btn_delete" data-id="${row.order_id}">Completed</button>
                        </div>`;                        
                    }else{
                        return `
                        <div class="text-center">
                            <button type="button" class="btn btn-success btn-sm btn_delete" data-id="${row.order_id}">Pending</button>
                        </div>`;                        
                    }
                }
            },
            {
                "data" : null,
                "render" : function(data, type, row){
                    if(row.order_status=='0' || row.order_status=='3'){
                        return `
                        <div class="text-center">
                            <a href="print_order.php?id=${row.order_id}" target="_blank"><i class="fa-solid fa-print"></i></a>
                        </div>`;
                    }else{                        
                        return `
                        <div class="text-center">
                            <a href="print_order.php?id=${row.order_id}" target="_blank"><i class="fa-solid fa-print"></i></a>
                            <?php if($_SESSION['user_type'] === 'Admin' || $_SESSION['user_type'] === 'User'){?>
                            <a href="edit_order_status.php?id=${row.order_id}" title="Click here to change Order Status" target="_blank"><i class="fa-solid fa-pencil"></i></a>
                            <!--button type="button" class="btn btn-danger btn-sm btn_delete" data-id="${row.order_id}"><i class="fa-solid fa-trash"></i></button-->
                            <?php }?>
                        </div>`;
                    }
                }
            }
        ]
    });

    $(document).on('click', '.btn_delete', function() {
        if(confirm("Are you sure you want to remove this Order?")){
            let id = $(this).data('id');
            $.ajax({
                url : 'order_ajax.php',
                method : 'POST',
                data : {id : id},
                success:function(data){
                    $('#orderTable').DataTable().ajax.reload();
                }
            });
        }
    });
    
    $(document).on('click', '#table-grid tbody > tr td a.view-item' , function() {
        $('#view-item-data').html('');
        var school_id = $(this).attr('data-s_id');
        var school_code = $(this).attr('data-code');
        var dataString = 'school_id='+ school_id;
        $('.confirm_modal-title').html('School Payments of ' + school_code);
        $.ajax({
        type: "POST",
        url: "view-school-payments.php",
        data: dataString,
        cache: false,
        success: function(html){
            $('#view-item-data').html(html);
            } 
        });
    });
    
});
    
    
</script>