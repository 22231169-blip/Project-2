<?php
header("Content-Type: application/json");
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST");
header("Access-Control-Allow-Headers: Content-Type");

// Local XAMPP settings. For online hosting, replace these values.
$host = "localhost";
$user = "root";
$pass = "";
$dbname = "uniserve_db";

$conn = mysqli_connect($host, $user, $pass, $dbname);

if (!$conn) {
    echo json_encode([
        "success" => false,
        "message" => "Database connection failed: " . mysqli_connect_error()
    ]);
    exit();
}

mysqli_set_charset($conn, "utf8mb4");

function clean($conn, $value) {
    return mysqli_real_escape_string($conn, trim($value));
}
?>
