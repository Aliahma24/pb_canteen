<?php
if($_SESSION['user_type']=='1'){
    $UserType = 'Student';
}else if($_SESSION['user_type']=='2'){
    $UserType = 'Teacher';
}else{
    $UserType = $_SESSION['user_type'];
}
?>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="utf-8" />
        <meta http-equiv="X-UA-Compatible" content="IE=edge" />
        <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
        <meta name="description" content="" />
        <meta name="author" content="" />
        <title>PB Canteen</title>
        <link href="asset/css/styles.css" rel="stylesheet" />
        <link rel="icon" type="image/png" sizes="16x16" href="asset/logo.png">
        <script src="https://use.fontawesome.com/releases/v6.3.0/js/all.js" crossorigin="anonymous"></script>
        <link rel="stylesheet" type="text/css" href="asset/vendor/datatables/dataTables.bootstrap5.min.css"/>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.4.1/dist/css/bootstrap.min.css" integrity="sha384-Vkoo8x4CGsO3+Hhxv8T/Q5PaXtkKtu6ug5TOeNV6gBiFeWPGFN9MuhOf23Q9Ifjh" crossorigin="anonymous">
        <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>        
    </head>
    <body>
        <nav class="sb-topnav navbar navbar-expand navbar-dark bg-dark">
            <!-- Navbar Brand-->
            <a class="navbar-brand ps-3" href="dashboard.php">PB Canteen</a>
            <!-- Sidebar Toggle-->
            <button class="btn btn-link btn-sm order-1 order-lg-0 me-4 me-lg-0" id="sidebarToggle" href="#!"><i class="fas fa-bars"></i></button>
            <!-- Navbar Search-->
            <form class="d-none d-md-inline-block form-inline ms-auto me-0 me-md-3 my-2 my-md-0">
                
            </form>
            <!-- Navbar-->
            <ul class="navbar-nav ms-auto ms-md-0 me-3 me-lg-4">
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" id="navbarDropdown" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false"><i class="fas fa-user fa-fw"></i></a>
                    <ul class="dropdown-menu dropdown-menu-end" aria-labelledby="navbarDropdown">
                        <li>
                            <a class="dropdown-item" href="javascript:;">
                                <span style="color:#0000FF;"><?= $_SESSION['user_name'];?></span> | 
                                <span style="color:#FF0000;"><?=$UserType;?></span>
                            </a>
                        </li>
                        <?php if(isset($_SESSION['user_type']) && $_SESSION['user_type'] === 'Admin'){?>
                        <li><a class="dropdown-item" href="user_profile.php">Profile</a></li>
                        <li><a class="dropdown-item" href="change_password.php">Change Password</a></li>
                        <?php }else{?>
                        <li><a class="dropdown-item" href="user_change_password.php">Change Password</a></li>
                        <?php }?>
                        <li><a class="dropdown-item" href="logout.php">Logout</a></li>
                    </ul>
                </li>
            </ul>
        </nav>
        <div id="layoutSidenav">
            <div id="layoutSidenav_nav">
                <nav class="sb-sidenav accordion sb-sidenav-dark" id="sidenavAccordion">
                    <div class="sb-sidenav-menu">
                        <div class="nav">                            
                            <a class="nav-link" href="dashboard.php">
                                <div class="sb-nav-link-icon"><i class="fas fa-tachometer-alt"></i></div>
                                Dashboard
                            </a>
                            <?php 
                            if(isset($_SESSION['user_type']) && $_SESSION['user_type'] === 'Admin'){
                            ?>
                            <a class="nav-link" href="wallet.php">
                                <div class="sb-nav-link-icon"><i class="fas fa-wallet"></i></div>
                                Wallet
                            </a>
                            <a class="nav-link" href="wallet_history.php">
                                <div class="sb-nav-link-icon"><i class="fas fa-wallet"></i></div>
                                Wallet History
                            </a>
                            <a class="nav-link" href="customer.php">
                                <div class="sb-nav-link-icon"><i class="fas fa-person"></i></div>
                                Customer
                            </a>
                            <a class="nav-link" href="category.php">
                                <div class="sb-nav-link-icon"><i class="fas fa-list"></i></div>
                                Category
                            </a>
                            <a class="nav-link" href="meal_plan.php">
                                <div class="sb-nav-link-icon"><i class="fas fa-bowl-food"></i></div>
                                Meal Plan
                            </a>
                            <a class="nav-link" href="user.php">
                                <div class="sb-nav-link-icon"><i class="fas fa-user-md"></i></div>
                                User
                            </a>
                            <a class="nav-link" href="product.php">
                                <div class="sb-nav-link-icon"><i class="fas fa-utensils"></i></div>
                                Product
                            </a>
                            <a class="nav-link" href="product_stock.php">
                                <div class="sb-nav-link-icon"><i class="fas fa-utensils"></i></div>
                                Product Stock
                            </a>
                            <a class="nav-link" href="report.php">
                                <div class="sb-nav-link-icon"><i class="fas fa-table"></i></div>
                                Report
                            </a>
                            <?php
                            }else if($_SESSION['user_type']=='1' || $_SESSION['user_type']=='2'){
                            ?>
                            <a class="nav-link" href="wallet.php">
                                <div class="sb-nav-link-icon"><i class="fas fa-wallet"></i></div>
                                Wallet
                            </a>
                            <a class="nav-link" href="wallet_history.php">
                                <div class="sb-nav-link-icon"><i class="fas fa-wallet"></i></div>
                                Wallet History
                            </a>
                            <?php }?>
                            <a class="nav-link" href="add_order.php">
                                <div class="sb-nav-link-icon"><i class="fas fa-cart-shopping"></i></div>
                                Create Order
                            </a>
                            <a class="nav-link" href="order.php">
                                <div class="sb-nav-link-icon"><i class="fas fa-notes-medical"></i></div>
                                Order History
                            </a>
                            <a class="nav-link" href="logout.php">
                                <div class="sb-nav-link-icon"><i class="fas fa-sign-out-alt"></i></div>
                                Logout
                            </a>
                        </div>
                    </div>
                    <div class="sb-sidenav-footer">
                        <div class="small">Logged in as:</div>
                        <?= $UserType;?>
                    </div>
                </nav>
            </div>
            <div id="layoutSidenav_content">
                <main>
                    <div class="container-fluid px-4 mb-4">