<?php
include "db.php";

$user_id = clean($conn, $_POST['user_id'] ?? '');
$category_id = clean($conn, $_POST['category_id'] ?? '');
$title = clean($conn, $_POST['title'] ?? '');
$description = clean($conn, $_POST['description'] ?? '');
$location = clean($conn, $_POST['location'] ?? '');
$priority = clean($conn, $_POST['priority'] ?? 'Medium');
$urgent = clean($conn, $_POST['urgent'] ?? '0');

if ($user_id == '' || $category_id == '' || $title == '' || $description == '' || $location == '') {
    echo json_encode(["success" => false, "message" => "Missing required fields"]);
    exit();
}

$sql = "INSERT INTO requests (user_id, category_id, title, description, location, priority, urgent, status, admin_note, assigned_office)
        VALUES ('$user_id', '$category_id', '$title', '$description', '$location', '$priority', '$urgent', 'Pending', '', 'Not assigned')";

if (mysqli_query($conn, $sql)) {
    echo json_encode(["success" => true, "message" => "Request added successfully"]);
} else {
    echo json_encode(["success" => false, "message" => "Failed to add request"]);
}
?>
