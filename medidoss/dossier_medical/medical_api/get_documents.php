<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

include "connexion.php";

$sql = "SELECT id, dossier_id, medicaments, dose, nbr_fois_par_jour, description, created_at FROM prescription";
$result = $conn->query($sql);

$data = [];

while ($row = $result->fetch_assoc()) {
    $data[] = $row;
}

echo json_encode($data);
?>





