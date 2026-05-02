<?php

require_once 'db_connect.php';
require_once 'auth_function.php';

checkAdminLogin();

$confData = getConfigData($pdo);

include('header.php');
?>

<h1 class="mt-4">Customer Management</h1>
<ol class="breadcrumb mb-4">
    <li class="breadcrumb-item"><a href="dashboard.php">Dashboard</a></li>
    <li class="breadcrumb-item active">Customer Management</li>
</ol>

<div class="card">
    <div class="card-header">
        <div class="row">
            <div class="col col-md-6"><b>Customer List</b></div>
            <div class="col col-md-6">
                <!--a href="javascript:;" class="btn btn-success btn-sm float-end">Add</a-->
            </div>
        </div>
    </div>
    <div class="card-body">
        <table id="customerTable" class="table table-bordered">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Reg. No / Emp. Code</th>
                    <th>Name</th>
                    <th>Mobile No</th>
                    <th>Grade</th>
                    <th>Section</th>
                    <th>Department</th>
                    <th>Designation</th>
                    <th>Type</th>
                    <th>Created on</th>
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
    $('#customerTable').DataTable({
        "processing": true,
        "serverSide": true,
        "order": [[1, 'desc']],
        "ajax": {
            "url": "customer_ajax.php",
            "type": "GET"
        },
        "columns": [
            { "data": "id" },
            { "data": "reg_no" },
            { "data": "name" },
            { "data": "mob_no" },
            { "data": "grade" },
            { "data": "section" },
            { "data": "department" },
            { "data": "designation" },
            { "data": "type" },
            { "data": "create_date" }
            /*{
                "data" : null,
                "render" : function(data, type, row){
                    return `
                    <div class="text-center">
                        <!--a href="javascript:;" class="btn btn-warning btn-sm">Edit</a-->
                    </div>`;
                }
            }*/
        ]
    });
    
});
</script>