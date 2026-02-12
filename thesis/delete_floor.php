<?php
include 'db.php';
header('Content-Type: application/json');

$data = json_decode(file_get_contents('php://input'), true);

$grave_id = (int)($data['grave_id'] ?? 0);
$floor    = $conn->real_escape_string($data['floor'] ?? '');

if ($grave_id <= 0 || empty($floor)) {
    echo json_encode(['success' => false, 'message' => 'Missing required fields']);
    exit;
}

$sql = "UPDATE grave_floors SET name = NULL, date_of_death = NULL, status = 'available' 
        WHERE grave_id = $grave_id AND floor = '$floor'";

if ($conn->query($sql)) {
    echo json_encode(['success' => true]);
} else {
    echo json_encode(['success' => false, 'message' => $conn->error]);
}

$conn->close();
?>