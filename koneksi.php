<?php
$host = "localhost";
$user = "root";     // username database
$pass = "@selvia151024";         // password database (biasanya kosong di XAMPP)
$db   = "db_projectu_i"; // ✅ TANPA &


$conn = mysqli_connect($host, $user, $pass, $db);

if (!$conn) {
    die("Koneksi gagal: " . mysqli_connect_error());
}
?>
