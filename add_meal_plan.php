<?php

require_once 'db_connect.php';
require_once 'auth_function.php';

checkAdminLogin();

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $month = $_POST['month'];
    $week = $_POST['week'];
    $meal_day = $_POST['meal_day'];
    $product_id = implode(", ", $_POST['product_id']);
    $UpdatedOn = date('Y-m-d H:i:s');
    
    // Validate inputs
    if (empty($month)) {
        $message = 'Month name is required.';
    } else {
        // Check if Category already exists
        $stmt = $pdo->prepare("SELECT COUNT(*) FROM meal_plans WHERE meal_month = ? AND meal_week = ? AND meal_day = ?");
        $stmt->execute([ $month, $week, $meal_day]);
        $count = $stmt->fetchColumn();

        if ($count > 0) {
            $message = 'This Meal Plan already exists.';
        } else {
            // Insert into database
            try {
                $stmt = $pdo->prepare("INSERT INTO `meal_plans`(`meal_month`, `meal_week`, `meal_day`, `product_id`, `create_date`, `modify_date`, `status`) VALUES (?, ?, ?, ?, ?, ?, ?)");
                $stmt->execute([ $month, $week, $meal_day, $product_id, $UpdatedOn, $UpdatedOn, '1']);
                header('location:meal_plan.php');
            } catch (PDOException $e) {
                $message = 'Database error: ' . $e->getMessage();
            }
        }
    }
}

include('header.php');
?>

<h1 class="mt-4">Add Meal Plan</h1>
<ol class="breadcrumb mb-4">
    <li class="breadcrumb-item"><a href="dashboard.php">Dashboard</a></li>
    <li class="breadcrumb-item"><a href="meal_plan.php">Meal Plans</a></li>
    <li class="breadcrumb-item active">Add Meal Plan</li>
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
            <div class="card-header">Add Meal Plan</div>
            <div class="card-body">
            <form method="post" action="add_meal_plan.php">
                <div class="mb-3">
                    <label for="month">Month</label>
                    <select id="month" name="month" class="form-select" required>
                        <option value="">Please select Month</option>
                        <option value="1">January</option>
                        <option value="2">Febuary</option>
                        <option value="3">March</option>
                        <option value="4">April</option>
                        <option value="5">May</option>
                        <option value="6">June</option>
                        <option value="7">July</option>
                        <option value="8">August</option>
                        <option value="9">September</option>
                        <option value="10">October</option>
                        <option value="11">November</option>
                        <option value="12">December</option>
                    </select>
                </div>
                <div class="mb-3">
                    <label for="week">Week</label>
                    <select id="week" name="week" class="form-select" required>
                        <option value="">Please select Week</option>
                        <option value="1">First</option>
                        <option value="2">Second</option>
                        <option value="3">Third</option>
                        <option value="4">Fourth</option>
                        <option value="5">Fifth</option>
                    </select>
                </div>
                <div class="mb-3">
                    <label for="meal_day">Meal Day</label>
                    <input type="date" id="meal_day" name="meal_day" class="form-control" required />
                </div>
                <div class="mb-3">
                    <label for="product">Product</label>
                    <select type="text" id="product_id" name="product_id[]" multiple class="form-select" required>
                        <option value="">Please select the Product</option>
                        <?php
                            $c = "SELECT * FROM `pos_product` WHERE `status` = '1' ORDER BY `product_name` ASC"; 
                            $Query = $pdo->query($c);
                            $Row = $Query->fetchAll(PDO::FETCH_ASSOC);
                            foreach($Row as $row){                        
                        ?>
                        <option value="<?=$row['product_id'];?>"><?=$row['product_name'];?></option>
                        <?php }?>
                    </select>
                </div>
                <input type="submit" value="Add Meal Plan" class="btn btn-primary">
            </form>
        </div>
    </div>
</div>

<?php
include('footer.php');
?>