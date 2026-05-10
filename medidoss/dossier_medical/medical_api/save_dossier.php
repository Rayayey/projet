<?php
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

include "connexion.php";

// ✅ vérification des données
if (!isset($_POST['patient_id'], $_POST['maladie'], $_POST['notes'])) {
    echo json_encode([
        "status" => "error",
        "message" => "missing fields"
    ]);
    exit;
}

// ✅ sécurisation
$patient_id = intval($_POST['patient_id']);
$maladie = $_POST['maladie'];
$notes = $_POST['notes'];

// ✅ requête préparée
$stmt = $conn->prepare("
    INSERT INTO dossier_medical (patient_id, maladie, notes)
    VALUES (?, ?, ?)
");

$stmt->bind_param("iss", $patient_id, $maladie, $notes);

// ✅ exécution + réponse complète
if ($stmt->execute()) {
    echo json_encode([
        "status" => "success",
        "dossier_id" => $conn->insert_id
    ]);
} else {
    echo json_encode([
        "status" => "error",
        "message" => "insert failed"
    ]);
}

$conn->close();
?>


