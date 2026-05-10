<?php
include "connexion.php";

header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: Content-Type");
header("Access-Control-Allow-Methods: POST, GET, OPTIONS");
header("Content-Type: application/json");

if ($_SERVER['REQUEST_METHOD'] == 'OPTIONS') {
    exit(0);
}

$name = $_POST['name'] ?? '';
$email = $_POST['email'] ?? '';
$password = $_POST['password'] ?? '';

if ($name == '' || $email == '' || $password == '') {
    echo json_encode([
        "status" => "error",
        "message" => "Champs vides"
    ]);
    exit;
}

$hash = password_hash($password, PASSWORD_BCRYPT);

$stmt = $conn->prepare(
    "INSERT INTO users (name, email, password, role) VALUES (?, ?, ?, 'patient')"
);

$stmt->bind_param("sss", $name, $email, $hash);

if ($stmt->execute()) {
    echo json_encode([
        "status" => "success",
        "message" => "Compte créé"
    ]);
} else {
    echo json_encode([
        "status" => "error",
        "message" => "Erreur création"
    ]);
}

$stmt->close();
$conn->close();
?>


	

