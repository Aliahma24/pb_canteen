<html>
<head>
<title> Non-Seamless-kit</title>
</head>
<body>
<center>

<?php include('Crypto.php')?>
<?php 

	error_reporting(1);
	
	$merchant_data='';
	$working_key='3E6202521390B75CDC9B8737C537BDC7';//Shared by CCAVENUES
	$access_code='AVJI04JF32AB24IJBA';//Shared by CCAVENUES
	
	foreach ($_POST as $key => $value){
		$merchant_data.=$key.'='.$value.'&';
	}

	$encrypted_data=encrypt($merchant_data,$working_key); // Method for encrypting the data.

?>
<form method="post" name="redirect" action="https://secure.ccavenue.ae/transaction/transaction.do?command=initiateTransaction"> 
<?php
echo "<input type=hidden name=encRequest value=$encrypted_data>";
echo "<input type=hidden name=access_code value=$access_code>";
?>
    <input type="submit" name="req" value="Submit" />
</form>
</center>
<script language='javascript'>document.redirect.submit();</script>
</body>
</html>

