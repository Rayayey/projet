<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

include "connexion.php";

$dossier_id = $_POST['dossier_id'];
$medicaments = $_POST['medicaments'];
$dose = $_POST['dose'];
$nbr = $_POST['nbr_fois_par_jour'];
$description = $_POST['description'];

$stmt = $conn->prepare("INSERT INTO prescription (dossier_id, medicaments, dose, nbr_fois_par_jour, description)
VALUES (?, ?, ?, ?, ?)");

$stmt->bind_param("issss", $dossier_id, $medicaments, $dose, $nbr, $description);

if ($stmt->execute()) {
    echo json_encode(["status" => "success"]);
}
?>

