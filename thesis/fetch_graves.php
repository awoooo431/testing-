<?php
include 'db.php';
header('Content-Type: application/json');

$result = $conn->query("SELECT id, name, section, lot_number, x_coord, y_coord, status FROM graves");

if (!$result) {
    echo json_encode(['error' => $conn->error]);
    exit;
}

$graves = [];
while ($row = $result->fetch_assoc()) {
    $graves[] = $row;
}

echo json_encode($graves);
$conn->close();
?>