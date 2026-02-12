<?php
include 'db.php';
header('Content-Type: application/json');

$data = json_decode(file_get_contents('php://input'), true);

$id   = (int)($data['id'] ?? 0);
$name = $conn->real_escape_string($data['name'] ?? '');

if ($id <= 0 || empty($name)) {
    echo json_encode(['success' => false, 'message' => 'Missing id or name']);
    exit;
}

$sql = "UPDATE graves SET name = '$name', status = 'occupied' WHERE id = $id";

if ($conn->query($sql)) {
    echo json_encode(['success' => true]);
} else {
    echo json_encode(['success' => false, 'message' => $conn->error]);
}

$conn->close();
?>