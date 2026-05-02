<?php include('Crypto.php')?>
<?php

	error_reporting(0);
	
    date_default_timezone_set('Asia/Dubai');

	$workingKey='3E6202521390B75CDC9B8737C537BDC7';		//Working Key should be provided here.
	$encResponse=$_POST["encResp"];			//This is the response sent by the CCAvenue Server
	$rcvdString=decrypt($encResponse,$workingKey);		//Crypto Decryption used as per the specified working key.
	$order_status="";
	$decryptValues=explode('&', $rcvdString);
	$dataSize=sizeof($decryptValues);
	echo "<center>";

	for($i = 0; $i < $dataSize; $i++) 
	{
		$information=explode('=',$decryptValues[$i]);
		if($i==3)	$order_status=$information[1];
        if($i==0)	$OrderNumber = $information[1];
	}

	if($order_status==="Success"){
		echo "<br>Thank you for your Payment, Your Wallet Successfully Updated ";
        /* Wallet Number wise Fetch Customer Data */
            
        require_once 'db_connect.php';
        
        $stmt = $pdo->prepare("SELECT * FROM wallet_history WHERE wallet_number = :wallet_number");
        $stmt->execute(['wallet_number' => $OrderNumber]);
        $WHRow = $stmt->fetch(PDO::FETCH_ASSOC);
        
        $Amount = $WHRow['amount'];
        $cust_id = $WHRow['cust_id'];
        $cust_type = $WHRow['cust_type'];
        $UpdateOn = date('Y-m-d H:i:s');
        
        $stmt = $pdo->prepare("UPDATE wallet_history SET payment_status = '1', `modify_date` = '".$UpdateOn."' WHERE wallet_number = '".$OrderNumber."' ");
        $stmt->execute();
        if($stmt){
            $stmt = $pdo->prepare("SELECT `balance` FROM `wallet` WHERE `cust_id` = '".$cust_id."' AND `cust_type` = '".$cust_type."'");
            $stmt->execute();
            
            $countqu = $stmt->fetchColumn();

            if($countqu > 0){    
                $stmt = $pdo->prepare("UPDATE `wallet` SET `balance` = (`balance` + '".$Amount."'), `modify_date` = '".$UpdateOn."' WHERE `cust_id` = '".$cust_id."' AND `cust_type` = '".$cust_type."' ");
                $stmt->execute();
            }else{
                $stmt = $pdo->prepare("INSERT INTO wallet (cust_id, cust_type, balance, create_date, modify_date, status) VALUES (?, ?, ?, ?, ?, ?)");
                $stmt->execute([ $cust_id, $cust_type, $Amount, $UpdateOn, $UpdateOn, '1']);                
            }    
            
            header("Location: wallet.php");
        }
		
	}else if($order_status==="Aborted"){
		echo "<br>Your Payment is not successfull. We will keep you posted regarding the status of your order through e-mail";
        header("Location: wallet_recharge.php");
	}else if($order_status==="Failure"){
		echo "<br>Your Payment is not successfull. However, the transaction has been declined.";
        header("Location: wallet_recharge.php");
	}else{
		echo "<br>Security Error. Illegal access detected";
        header("Location: dashboard.php");	
	}

	/*echo "<br><br>";

	echo "<table cellspacing=4 cellpadding=4>";
	for($i = 0; $i < $dataSize; $i++) 
	{
		$information=explode('=',$decryptValues[$i]);
	    	echo '<tr><td>'.$information[0].'</td><td>'.$information[1].'</td></tr>';
	}

	echo "</table><br>";*/
	echo "</center>";
?>
