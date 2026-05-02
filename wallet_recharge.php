<?php

require_once 'db_connect.php';
require_once 'auth_function.php';

//checkAdminLogin();

include('header.php');
?>

<h1 class="mt-4">Add Wallet</h1>
<ol class="breadcrumb mb-4">
    <li class="breadcrumb-item"><a href="dashboard.php">Dashboard</a></li>
    <li class="breadcrumb-item"><a href="wallet.php">Wallet Details</a></li>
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
            <form method="post" action="wallet_recharge_ajax.php">
                <div class="mb-3">
                    <label for="wallet">Wallet Amount</label>
                    <input type="number" id="actual_amount" name="actual_amount" placeholder="Enter the Amount of: 50, 100, 200, 500" class="form-control" step="1.00" min="20.00" oninput="changeQuantity(this.value)">
                </div>
                <div class="mb-3">
                    <label for="wallet">Convenience Fees</label>
                    <input type="number" id="convenience_fee" name="convenience_fee" value="0.00" readonly class="form-control" step="1.00">
                </div>
                <div class="mb-3">
                    <label for="wallet">Total Amount</label>
                    <input type="number" id="totalvalue" name="totalvalue" value="0.00" readonly class="form-control" step="1.00">
                </div>
                <input type="hidden" id="TotalAmount" readonly name="TotalAmount" value="0.00">
                <input type="submit" value="Add Wallet" class="btn btn-primary">
            </form>
        </div>
    </div>
</div>
    <script>
        function changeQuantity(itemId, newQuantity) {
            var actual_amount = parseInt($('#actual_amount').val());
            var convenience_fee = 0;
            var totalamount = 0;
            convenience_fee = parseFloat(((actual_amount * 7) / 100), 2);
            totalamount = actual_amount + convenience_fee;
            $('#convenience_fee').val(convenience_fee);
            $('#TotalAmount').val(totalamount);
            $('#totalvalue').val(totalamount);
        }
    </script>
<?php
include('footer.php');
?>