<?php
include "db.php";

$email = clean($conn, $_POST['email'] ?? '');
$password = clean($conn, $_POST['password'] ?? '');

$sql = "SELECT user_id, full_name, email, role, created_at FROM users WHERE email='$email' AND password='$password' LIMIT 1";
$result = mysqli_query($conn, $sql);

if ($row = mysqli_fetch_assoc($result)) {
    echo json_encode([
        "success" => true,
        "message" => "Login successful",
        "user" => $row
    ]);
} else {
    echo json_encode([
        "success" => false,
        "message" => "Invalid email or password"
    ]);
}
?>
