<?php
include "db.php";

$request_id = clean($conn, $_POST['request_id'] ?? '');
$title = clean($conn, $_POST['title'] ?? '');
$description = clean($conn, $_POST['description'] ?? '');
$location = clean($conn, $_POST['location'] ?? '');
$priority = clean($conn, $_POST['priority'] ?? 'Medium');
$urgent = clean($conn, $_POST['urgent'] ?? '0');
$status = clean($conn, $_POST['status'] ?? 'Pending');
$admin_note = clean($conn, $_POST['admin_note'] ?? '');
$assigned_office = clean($conn, $_POST['assigned_office'] ?? 'Not assigned');

$sql = "UPDATE requests SET
        title='$title',
        description='$description',
        location='$location',
        priority='$priority',
        urgent='$urgent',
        status='$status',
        admin_note='$admin_note',
        assigned_office='$assigned_office'
        WHERE request_id='$request_id'";

if (mysqli_query($conn, $sql)) {
    echo json_encode(["success" => true, "message" => "Request updated successfully"]);
} else {
    echo json_encode(["success" => false, "message" => "Failed to update request"]);
}
?>
