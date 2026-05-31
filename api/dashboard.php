<?php
include "db.php";

$user_id = clean($conn, $_GET['user_id'] ?? '0');
$role = clean($conn, $_GET['role'] ?? 'student');

$where = "";
if ($role != 'admin') {
    $where = "WHERE user_id='$user_id'";
}

function countRows($conn, $where, $extra) {
    $sql = "SELECT COUNT(*) AS total FROM requests $where";
    if ($extra != '') {
        if ($where == '') {
            $sql .= " WHERE $extra";
        } else {
            $sql .= " AND $extra";
        }
    }
    $result = mysqli_query($conn, $sql);
    return mysqli_fetch_assoc($result)['total'];
}

$total = countRows($conn, $where, "");
$pending = countRows($conn, $where, "status='Pending'");
$in_progress = countRows($conn, $where, "status='In Progress'");
$solved = countRows($conn, $where, "status='Solved'");
$rejected = countRows($conn, $where, "status='Rejected'");
$urgent = countRows($conn, $where, "urgent=1");

echo json_encode([
    "success" => true,
    "total" => $total,
    "pending" => $pending,
    "in_progress" => $in_progress,
    "solved" => $solved,
    "rejected" => $rejected,
    "urgent" => $urgent
]);
?>
