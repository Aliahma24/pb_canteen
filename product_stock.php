<?php

require_once 'db_connect.php';
require_once 'auth_function.php';

checkAdminLogin();

$errors = [];
$message = '';

if (isset($_POST['Upload'])) {

    $UpdateOn = date('Y-m-d H:i:s');
    $product_stock = $_FILES['product_stock']['name'];
    if(!empty($product_stock)){
        $handle = fopen($_FILES['product_stock']['tmp_name'], "r");
        $headerLine = true;
        fgetcsv($handle, 1000, ",");
        $count=0;
        $already=array();
        $not_upload=array();
        $success_upload=array();
        $error=0;
        $false_query=0;

        while (($data = fgetcsv($handle, 1000, ",")) !== FALSE){	
            $product_id = trim($data[0]);
            if(is_numeric($product_id)){
                $stock = trim($data[3]);
                if(!empty($stock)){
                    $stock = $stock;
                }else{
                    $stock = 0;
                }

                $stmt = $pdo->prepare("UPDATE pos_product SET stock = ? WHERE product_id = ?");
                $stmt->execute([$stock, $product_id]);
                if($stmt){
                    $stocklog = $pdo->prepare("INSERT INTO `log_stock`(`order_id`, `pid`, `qty`, `type`, `create_date`) VALUES (?, ?, ?, ?, ?)");
                    $stocklog->execute([ 0, $product_id, $stock, '1', $UpdateOn]);            
                }
            }else{
                continue;
            }
        }
        if($stmt){        
            header("Location: product.php");
            exit;
        }else{
            $errors[] = "Stock not uploaded successfully";
        }
    }else{
        $errors[] = "Please Upload CSV File";
        $message = '<ul class="list-unstyled">';
        foreach ($errors as $error) {
            $message .= '<li>' . $error . '</li>';
        }
        $message .= '</ul>';        
    }
    
}

if(isset($_POST["Export"])){

    header('Content-Type: text/csv; charset=utf-8');  
    header('Content-Disposition: attachment; filename=data.csv');  
    $output = fopen("php://output", "w");  
    fputcsv($output, array('ID', 'Product Name', 'Bar Code', 'Stock'));  
    $query = $pdo->prepare("SELECT `product_id`, `product_name`, `bar_code` FROM `pos_product` WHERE `status` = '1'");  
    $query->execute();
    $data = $query->fetchAll(PDO::FETCH_ASSOC);
    foreach($data as $RowData){
        fputcsv($output, $RowData);  
    }  
    fclose($output);  
 }

include('header.php');

?>

<h1 class="mt-4">Add Product Stock</h1>
<ol class="breadcrumb mb-4">
    <li class="breadcrumb-item"><a href="dashboard.php">Dashboard</a></li>
    <li class="breadcrumb-item"><a href="product.php">Product Stock</a></li>
    <li class="breadcrumb-item active">Add Product Stock</li>
</ol>
<?php
if($message !== ''){
    echo '<div class="alert alert-danger">'.$message.'</div>';
}
?>
<div class="row">
    <div class="col-md-4">
        <div class="card">
            <div class="card-header">Add Product Stock</div>
                <div class="card-body">
                    <form method="POST" action="product_stock.php" enctype="multipart/form-data">
                        <div class="mb-3">
                            <label for="product_stock">Upload CSV File</label>
                            <input type="file" name="product_stock" accept=".csv"/>
                        </div>
                        <div class="mt-4">
                            <button type="submit" name="Export" class="btn btn-sm btn-info">Export CSV</button>
                            <button type="submit" name="Upload" class="btn btn-primary" style="float: right;">Add Stock</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
<?php
include('footer.php');
?>
