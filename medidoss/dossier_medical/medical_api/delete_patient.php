<?php
header("Access-Control-Allow-Origin: *");
include "connexion.php";

$id = $_POST['id'] ?? '';

if ($id == '') {
    echo "missing_id";
    exit;
}

$sql = "DELETE FROM patients WHERE id='$id'";

echo mysqli_query($conn, $sql) ? "success" : "error";
?>