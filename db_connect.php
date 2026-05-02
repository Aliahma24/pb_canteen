<?php
// Fallback for local development
if (file_exists('config.php')) {
    include_once 'config.php';
}

$host = getenv('MYSQLHOST') ?: (defined('DB_HOST') ? DB_HOST : 'localhost');
$dbname = getenv('MYSQLDATABASE') ?: (defined('DB_NAME') ? DB_NAME : 'phindbooks_canteen');
$user = getenv('MYSQLUSER') ?: (defined('DB_USER') ? DB_USER : 'root');
$pass = getenv('MYSQLPASSWORD') ?: (defined('DB_PASS') ? DB_PASS : '');
$port = getenv('MYSQLPORT') ?: (defined('DB_PORT') ? DB_PORT : '3306');

try {
    $pdo = new PDO("mysql:host=$host;dbname=$dbname;port=$port", $user, $pass);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch (PDOException $e) {
    die('DB ERROR: ' . $e->getMessage());
}
?>