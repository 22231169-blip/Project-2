<?php
include "db.php";

$request_id = clean($conn, $_POST['request_id'] ?? '');

$sql = "DELETE FROM requests WHERE request_id='$request_id'";

if (mysqli_query($conn, $sql)) {
    echo json_encode(["success" => true, "message" => "Request deleted successfully"]);
} else {
    echo json_encode(["success" => false, "message" => "Failed to delete request"]);
}
?>
