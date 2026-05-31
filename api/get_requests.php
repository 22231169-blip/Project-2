<?php
include "db.php";

$user_id = clean($conn, $_GET['user_id'] ?? '0');
$role = clean($conn, $_GET['role'] ?? 'student');

$where = "";
if ($role != 'admin') {
    $where = "WHERE r.user_id='$user_id'";
}

$sql = "SELECT r.request_id, r.user_id, r.category_id, r.title, r.description, r.location,
               r.priority, r.urgent, r.status, r.admin_note, r.assigned_office, r.created_at,
               c.category_name, u.full_name
        FROM requests r
        INNER JOIN categories c ON r.category_id = c.category_id
        INNER JOIN users u ON r.user_id = u.user_id
        $where
        ORDER BY r.request_id DESC";

$result = mysqli_query($conn, $sql);

$data = [];
while ($row = mysqli_fetch_assoc($result)) {
    $data[] = $row;
}

echo json_encode([
    "success" => true,
    "data" => $data
]);
?>
