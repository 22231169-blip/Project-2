<?php
include "db.php";

$sql = "SELECT user_id, full_name, email, role, created_at FROM users WHERE role='student' ORDER BY user_id DESC";
$result = mysqli_query($conn, $sql);

$data = [];
while ($row = mysqli_fetch_assoc($result)) {
    $data[] = $row;
}

echo json_encode(["success" => true, "data" => $data]);
?>
