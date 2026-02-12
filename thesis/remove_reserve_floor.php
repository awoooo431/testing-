<?php
include 'db.php';
header('Content-Type: application/json');

$data = json_decode(file_get_contents('php://input'), true);
$grave_id = (int)$data['grave_id'];
$floor = $conn->real_escape_string($data['floor']);

if (!$grave_id || !$floor) {
    echo json_encode(['success' => false, 'message' => 'Missing data']);
    exit;
}

$sql = "UPDATE grave_floors SET status = 'available' 
        WHERE grave_id = $grave_id AND floor = '$floor'";

if ($conn->query($sql)) {
    echo json_encode(['success' => true]);
} else {
    echo json_encode(['success' => false, 'message' => $conn->error]);
}

$conn->close();
?>