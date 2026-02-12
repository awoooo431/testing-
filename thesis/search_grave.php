<?php
include 'db.php';
header('Content-Type: application/json');

$name = isset($_GET['name']) ? $conn->real_escape_string($_GET['name']) : '';

if (empty($name)) {
    echo json_encode(null);
    exit;
}

$result = $conn->query("
    SELECT id, x_coord, y_coord, name, section, lot_number, status
    FROM graves
    WHERE name LIKE '%$name%'
    LIMIT 1
");

if ($result->num_rows > 0) {
    echo json_encode($result->fetch_assoc());
} else {
    echo json_encode(null);
}

$conn->close();
?>