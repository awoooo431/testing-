<?php
include 'db.php';
header('Content-Type: application/json');

$data = json_decode(file_get_contents('php://input'), true);

$grave_id = (int)($data['grave_id'] ?? 0);
$floor    = $conn->real_escape_string($data['floor'] ?? '');
$name     = $conn->real_escape_string($data['name'] ?? '');
$dod      = $conn->real_escape_string($data['date_of_death'] ?? '');

if ($grave_id <= 0 || empty($floor) || empty($name)) {
    echo json_encode(['success' => false, 'message' => 'Missing required fields']);
    exit;
}

$sql = "INSERT INTO grave_floors (grave_id, floor, name, date_of_death, status) 
        VALUES ($grave_id, '$floor', '$name', " . ($dod ? "'$dod'" : "NULL") . ", 'occupied')
        ON DUPLICATE KEY UPDATE name = '$name', date_of_death = " . ($dod ? "'$dod'" : "NULL") . ", status = 'occupied'";

if ($conn->query($sql)) {
    echo json_encode(['success' => true]);
} else {
    echo json_encode(['success' => false, 'message' => $conn->error]);
}

$conn->close();
?>