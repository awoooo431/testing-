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

$sql = "INSERT INTO grave_floors (grave_id, floor, name, date_of_death, status) 
        VALUES ($grave_id, '$floor', NULL, NULL, 'reserved')
        ON DUPLICATE KEY UPDATE status = 'reserved'";

if ($conn->query($sql)) {
    echo json_encode(['success' => true]);
} else {
    echo json_encode(['success' => false, 'message' => $conn->error]);
}

$conn->close();
?>