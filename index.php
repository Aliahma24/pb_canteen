<?php

if (!file_exists('db_connect.php')) {
    header('Location: install.php');
    exit;
}

require_once 'db_connect.php';

require_once 'auth_function.php';

redirectIfLoggedIn();

$errors = [];

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $email = trim($_POST['user_email']);
    $password = trim($_POST['user_password']);

    /*if (empty($email)) {
        $errors[] = "Email is required.";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format.";
    }*/

    if (empty($password)) {
        $errors[] = "Password is required.";
    }

    if (empty($errors)) {
        try {
            $stmt = $pdo->prepare("SELECT * FROM tbl_client WHERE reg_no = ? OR mob_no = ? ");
            $stmt->execute([$email, $email]);
            $user = $stmt->fetch(PDO::FETCH_ASSOC);
            if($user){
                if($password == $user['password']){
                    if($user['delete_status'] === 0){
                        $_SESSION['user_id'] = $user['id'];
                        $_SESSION['user_type'] = $user['type'];
                        $_SESSION['user_name'] = $user['name'];
                        $_SESSION['user_logged_in'] = true;
                        header('Location: dashboard.php');
                        exit;
                    } else {
                        $errors[] = "Your Account is disabled";
                    }
                } else {
                    $errors[] = "Wrong Password.";
                }
            } else {
                $errors[] = "Wrong Email";
            }
        } catch (PDOException $e) {
            $errors[] = "DB ERROR: " . $e->getMessage();
        }
    }
}


?>
<!DOCTYPE html>
<html>
<head>
    <title>PB Canteen</title>
    <link href="asset/vendor/bootstrap/bootstrap.min.css" rel="stylesheet" crossorigin="anonymous">
    <link rel="icon" type="image/png" sizes="16x16" href="asset/logo.png">
</head>
<body>
    <main>
        <div class="container">
            <center><img src="asset/logo.png" class="img-responsive" width="150px;"></center>
            <div class="row">
                <div class="col-md-4">&nbsp;</div>
                <div class="col-md-4">
                    <?php if (!empty($errors)) { ?>
                        <div class="alert alert-danger">
                            <ul class="list-unstyled">
                                <?php foreach ($errors as $error) { ?>
                                    <li><?php echo htmlspecialchars($error); ?></li>
                                <?php } ?>
                            </ul>
                        </div>
                    <?php } ?>
                    <div class="card">
                        <div class="card-header"><b>Parent/Student/Teacher Login</b></div>
                        <div class="card-body">
                            <form method="post" action="">
                                <div class="mb-3">
                                    <label for="user_email" class="form-label">Reg. No / Emp. Code / Mobile Number:</label>
                                    <input type="text" id="user_email" name="user_email" class="form-control">
                                </div>
                                <div class="mb-3">
                                    <label for="user_password" class="form-label">Password:</label>
                                    <input type="password" id="user_password" name="user_password" class="form-control">
                                </div>
                                <input type="submit" value="Login" class="btn btn-primary">
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>
</body>
</html>