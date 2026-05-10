<?php

header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json");

include "connexion.php";

// 🔥 récupérer tous les patients
$sql = "SELECT * FROM patients";

$result = mysqli_query($conn, $sql);

$patients = [];

while ($row = mysqli_fetch_assoc($result)) {
    $patients[] = $row;
}

// 🔥 envoyer JSON
echo json_encode($patients);

?>