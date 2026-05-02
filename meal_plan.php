
<?php

require_once 'db_connect.php';
require_once 'auth_function.php';

checkAdminLogin();

include('header.php');
?>

<h1 class="mt-4">Meal Plans</h1>
<ol class="breadcrumb mb-4">
    <li class="breadcrumb-item"><a href="dashboard.php">Dashboard</a></li>
    <li class="breadcrumb-item active">Meal Plans</li>
</ol>

<div class="card">
    <div class="card-header">
        <div class="row">
            <div class="col col-md-6"><b>Meal Plans</b></div>
            <div class="col col-md-6">
                <a href="add_meal_plan.php" class="btn btn-success btn-sm float-end">Add</a>
            </div>
        </div>
    </div>
    <div class="card-body">
        <table id="MealPlanTable" class="table table-bordered">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Month</th>
                    <th>Week</th>
                    <th>Meal Day</th>
                    <th>Products</th>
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
    $('#MealPlanTable').DataTable({
        "processing": true,
        "serverSide": true,
        "ajax": {
            "url": "meal_plan_ajax.php",
            "type": "GET"
        },
        "columns": [
            { "data": "id" },
            { "data": "meal_month" },
            { "data": "meal_week" },
            { "data": "meal_day" },
            { "data": "product_id" },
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
            }
        ]
    });
});
</script>