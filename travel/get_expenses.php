<?php
header('Content-Type: application/json');
include 'config.php';

$sql = "SELECT category, amount FROM travel_expenses";
$result = $conn->query($sql);

$data = [];
while ($row = $result->fetch_assoc()) {
    $data[] = $row;
}

echo json_encode($data);
?>
