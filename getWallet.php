<?php
require_once 'db_connect.php';
require_once 'auth_function.php';

extract($_REQUEST);
if($cust_id!=0){
    $c = "SELECT * FROM `wallet` WHERE `cust_id` = '".$cust_id."' AND `cust_type` = '".$user_type."' AND `status` = '1' ORDER BY `id` DESC LIMIT 1"; 

    $Query = $pdo->prepare($c);
    $Query->execute();
    $Row = $Query->fetch(PDO::FETCH_ASSOC);
    echo $Row['balance'];
}else{
    echo 0.00;
}
?>
