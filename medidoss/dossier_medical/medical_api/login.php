<?php
include "connexion.php";

header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: Content-Type");
header("Access-Control-Allow-Methods: POST, GET, OPTIONS");
header("Content-Type: application/json");

if ($_SERVER['REQUEST_METHOD'] == 'OPTIONS') {
    exit(0);
}

$email = $_POST['email'] ?? '';
$password = $_POST['password'] ?? '';

if ($email == '' || $password == '') {
    echo json_encode([
        "status" => "error",
        "message" => "Champs vides"
    ]);
    exit;
}

$stmt = $conn->prepare(
    "SELECT id, name, email, password, role FROM users WHERE email = ?"
);

$stmt->bind_param("s", $email);
$stmt->execute();

$result = $stmt->get_result();

if ($row = $result->fetch_assoc()) {

    if (password_verify($password, $row['password'])) {

        echo json_encode([
            "status" => "success",
            "id" => $row['id'],
            "name" => $row['name'],
            "email" => $row['email'],
            "role" => $row['role']
        ]);

    } else {
        echo json_encode([
            "status" => "error",
            "message" => "Mot de passe incorrect"
        ]);
    }

} else {
    echo json_encode([
        "status" => "error",
        "message" => "Email introuvable"
    ]);
}

$stmt->close();
$conn->close();
?>

	
