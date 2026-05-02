<?php
// Fallback for local development
if (file_exists('config.php')) {
    include_once 'config.php';
}

$url = getenv('MYSQL_URL') ?: getenv('MYSQLURL');

if ($url) {
    // Use MYSQL_URL if available
    try {
        $pdo = new PDO($url);
        $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    } catch (PDOException $e) {
        die('DB ERROR (URL): ' . $e->getMessage());
    }
} else {
    // Fallback to individual variables
    $host = getenv('MYSQLHOST') ?: getenv('MYSQL_HOST') ?: (defined('DB_HOST') ? DB_HOST : 'localhost');
    $dbname = getenv('MYSQLDATABASE') ?: getenv('MYSQL_DATABASE') ?: (defined('DB_NAME') ? DB_NAME : 'phindbooks_canteen');
    $user = getenv('MYSQLUSER') ?: getenv('MYSQL_USER') ?: (defined('DB_USER') ? DB_USER : 'root');
    $pass = getenv('MYSQLPASSWORD') ?: getenv('MYSQL_PASSWORD') ?: (defined('DB_PASS') ? DB_PASS : '');
    $port = getenv('MYSQLPORT') ?: getenv('MYSQL_PORT') ?: (defined('DB_PORT') ? DB_PORT : '3306');

    try {
        $pdo = new PDO("mysql:host=$host;dbname=$dbname;port=$port", $user, $pass);
        $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    } catch (PDOException $e) {
        die('DB ERROR (VARS): ' . $e->getMessage());
    }
}
?>