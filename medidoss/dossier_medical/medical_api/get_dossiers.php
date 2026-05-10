
<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

include "connexion.php";

$result = $conn->query("SELECT * FROM dossier_medical ORDER BY id DESC");

$data = [];

while ($row = $result->fetch_assoc()) {
    $data[] = $row;
}

echo json_encode($data);
$conn->close();
?>


