<?php
$servername = "localhost";
$username   = "root";
$password   = "";
$dbname     = "grave_locator_offline_db";  // ← change if your DB name is different

$conn = new mysqli($servername, $username, $password, $dbname);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
?>