<?php

    require_once 'db_connect.php';
    require_once 'auth_function.php';
    
    $stmt = $pdo->prepare("SELECT `wallet_number` FROM `wallet_history` WHERE `w_type` = '1' AND `wallet_number` LIKE '%".date('Ymd')."%' ORDER BY `wallet_number` DESC");

    $stmt->execute();
    $countqu = $stmt->fetchColumn();

    if($countqu > 0){        
        $Count = substr($countqu, 9);
        $Count = $Count + 1;

        if(strlen($Count) <= 1){
            $Count = '00'.$Count;
        }else if(strlen($Count) > 1 && strlen($Count) <= 2){
            $Count = '0'.$Count;
        }else{
            $Count = $Count;
        }
    }else{ 
        $Count = '001';
    }
    $OrderNo = date('Ymd').''.$Count;

    if ($_SERVER['REQUEST_METHOD'] == 'POST') {
        $cust_id = $_SESSION['user_id'];
        $cust_type = $_SESSION['user_type'];
        $actual_amount = trim($_POST['actual_amount']);
        $TotalAmount = trim($_POST['TotalAmount']);
        $UpdatedOn = date('Y-m-d H:i:s');

        // Check if Category already exists
        $stmt = $pdo->prepare("SELECT COUNT(*) FROM wallet WHERE cust_id = ?");
        $stmt->execute([ $customer]);
        $count = $stmt->fetchColumn();

        if ($count > 0) {
            $message = 'Customer with this name already exists.';
        } else {
            // Insert into database
            try {
                $stmt = $pdo->prepare("INSERT INTO `wallet_history`(`order_id`, `cust_id`, `cust_type`, `w_type`, `amount`, `wallet_number`, `create_date`, `modify_date`, `status`, `payment_status`) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");
                $stmt->execute([ 0, $cust_id, $cust_type, '1', $actual_amount, $OrderNo, $UpdatedOn, $UpdatedOn, '1', '0']);
            } catch (PDOException $e) {
                $message = 'Database error: ' . $e->getMessage();
            }
        }
    }
?>


<html>
    <head>
        <title>&nbsp;</title>
                <script src="asset/vendor/jquery/jquery-3.6.0.min.js"></script>
    </head>
    <body>
 
        <form method="post" name="customerData" id="frmTransaction" action="ccavRequestHandler.php">            
            <table width="40%" height="100" border='1' align="center" style="display:block;">
                <input type="text" name="merchant_id" value="49213"/>
                <input type="text" name="order_id" value="<?=$OrderNo;?>"/>
                <input type="text" name="amount" value="<?=$TotalAmount;?>"/>
                <input type="text" name="currency" value="<?=getConfigData($pdo)['currency'];?>"/>
                <input type="text" name="redirect_url" value="https://phindbooks.ae/canteen/ccavResponseHandler.php"/>
                <input type="text" name="cancel_url" value="https://phindbooks.ae/canteen/ccavResponseHandler.php"/>
                <input type="text" name="language" value="EN"/>
                <tr>
                    <td></td><td><INPUT TYPE="submit" name="submitted" value="CheckOut" /></td>
                </tr>
            </table>
        </form>
        <script>
        document.onkeydown = function(e) {
                if (e.ctrlKey && 
                    (e.keyCode === 67 || 
                     e.keyCode === 86 || 
                     e.keyCode === 85 || 
                     e.keyCode === 117)) {
                    //alert('not allowed');
                    return false;
                } else {
                    return true;
                }
        };
        document.addEventListener('contextmenu', event => event.preventDefault());
            $(function() {
                $('#frmTransaction').delay(0).submit();
            });
        
            /*window.onload = function() {
                var d = new Date().getTime();
                document.getElementById("tid").value = d;
            };*/
        </script>
    </body>
</html>
