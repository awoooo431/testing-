<?php
include 'db.php'; // dapat may db.php ka na with $conn
header('Content-Type: application/json');

$data = json_decode(file_get_contents('php://input'), true);

$id     = (int)($data['id'] ?? 0);
$status = $conn->real_escape_string($data['status'] ?? '');
$name   = $conn->real_escape_string($data['name'] ?? '');

if ($id <= 0 || !in_array($status, ['available', 'reserved', 'occupied'])) {
    echo json_encode(['success' => false, 'message' => 'Invalid data']);
    exit;
}

$sql = "UPDATE graves SET status = '$status'";
if ($status === 'occupied') {
    $sql .= ", name = '$name'";
} else {
    $sql .= ", name = NULL";
}
$sql .= " WHERE id = $id";

if ($conn->query($sql)) {
    echo json_encode(['success' => true]);
} else {
    echo json_encode(['success' => false, 'message' => $conn->error]);
}

$conn->close();
?>