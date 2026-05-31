<?php
include "db.php";

$full_name = clean($conn, $_POST['full_name'] ?? '');
$email = clean($conn, $_POST['email'] ?? '');
$password = clean($conn, $_POST['password'] ?? '');

if ($full_name == '' || $email == '' || $password == '') {
    echo json_encode(["success" => false, "message" => "Please fill all fields"]);
    exit();
}

$checkSql = "SELECT user_id FROM users WHERE email='$email' LIMIT 1";
$checkResult = mysqli_query($conn, $checkSql);

if (mysqli_num_rows($checkResult) > 0) {
    echo json_encode(["success" => false, "message" => "Email already exists"]);
    exit();
}

$sql = "INSERT INTO users (full_name, email, password, role) VALUES ('$full_name', '$email', '$password', 'student')";

if (mysqli_query($conn, $sql)) {
    $newId = mysqli_insert_id($conn);
    echo json_encode([
        "success" => true,
        "message" => "Account created successfully",
        "user" => [
            "user_id" => $newId,
            "full_name" => $full_name,
            "email" => $email,
            "role" => "student",
            "created_at" => date("Y-m-d H:i:s")
        ]
    ]);
} else {
    echo json_encode(["success" => false, "message" => "Failed to create account"]);
}
?>
