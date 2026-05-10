

<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: *");
header("Access-Control-Allow-Methods: *");

include "connexion.php";

$name = $_POST['name'] ?? '';
$age = $_POST['age'] ?? '';
$blood = $_POST['blood'] ?? '';
$allergy = $_POST['allergy'] ?? '';
$maladie = $_POST['maladie'] ?? '';
$phone = $_POST['phone'] ?? '';

if ($name == '' || $age == '') {
    echo "missing_data";
    exit;
}

$sql = "INSERT INTO patients
(name, age, blood, allergy, maladie, phone)
VALUES
('$name', '$age', '$blood', '$allergy', '$maladie', '$phone')";

if (mysqli_query($conn, $sql)) {
    echo "success";
} else {
    echo mysqli_error($conn);
}
?>