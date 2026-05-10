<?php
include "connexion.php";

$id = $_POST['id'];
$name = $_POST['name'];
$age = $_POST['age'];
$blood = $_POST['blood'];
$allergy = $_POST['allergy'];
$phone = $_POST['phone'];
$maladie = $_POST['maladie'];

$sql = "UPDATE patients SET 
name='$name',
age='$age',
blood='$blood',
allergy='$allergy',
phone='$phone',
maladie='$maladie'
WHERE id='$id'";

echo mysqli_query($conn, $sql) ? "success" : "error";
?>
