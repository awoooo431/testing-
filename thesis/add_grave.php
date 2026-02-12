<?php
include 'db.php';
header('Content-Type: application/json');

$data = json_decode(file_get_contents('php://input'), true);

$name   = $conn->real_escape_string($data['name']   ?? '');
$dob    = $conn->real_escape_string($data['dob']    ?? '');
$dod    = $conn->real_escape_string($data['dod']    ?? '');
$floor  = (int)($data['floor'] ?? rand(1,3));

if (empty($name) || empty($dob) || empty($dod)) {
    echo json_encode(['success' => false, 'message' => 'Missing required fields']);
    exit;
}

$section = 'Open Graves';
$lot     = 'OG-' . rand(10,99);
$x       = 400 + rand(0, 300);
$y       = 200 + rand(0, 200);

$sql = "INSERT INTO graves (name, section, lot_number, floor, date_of_birth, date_of_death, x_coord, y_coord, status)
        VALUES ('$name', '$section', '$lot', $floor, '$dob', '$dod', $x, $y, 'occupied')";

if ($conn->query($sql)) {
    echo json_encode(['success' => true]);
} else {
    echo json_encode(['success' => false, 'message' => $conn->error]);
}

$conn->close();
?>