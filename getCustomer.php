<?php
require_once 'db_connect.php';
require_once 'auth_function.php';

extract($_REQUEST);

if($user_type=='2'){
    $c = "SELECT * FROM `tbl_client` WHERE `type` = '2' AND `delete_status` = 0"; 
}else if($user_type=='1' && !empty($grade)){
    $c = "SELECT * FROM `tbl_client` WHERE `type` = '1' AND `grade` = '".$grade."' AND `delete_status` = 0";
}else{
    $c = "SELECT * FROM `tbl_client` WHERE `type` = '1' AND `grade` = '1' AND `delete_status` = 0"; 
}
$Query = $pdo->query($c);
$Row = $Query->fetchAll(PDO::FETCH_ASSOC);
?>
    <option value="0">Walk-in Customer</option>
<?php
foreach($Row as $row){
    $value = $row['id'];
?>
	<option value="<?php echo $value; ?>"><?php echo $row['name']; ?></option>
<?php 
    }
?>
