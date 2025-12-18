<?php
session_start();
include "koneksi.php";

if (!isset($_SESSION['id_user'])) {
    header("Location: login.php");
    exit;
}

$keranjang = $_SESSION['keranjang'] ?? [];
if (empty($keranjang)) {
    header("Location: keranjang.php");
    exit;
}

$id_user = $_SESSION['id_user'];
$total = 0;

foreach ($keranjang as $item) {
    $total += $item['harga'] * $item['qty'];
}

// simpan ke tabel pesanan
mysqli_query($conn, "INSERT INTO pesanan (id_user, total) VALUES ('$id_user','$total')");
$id_pesanan = mysqli_insert_id($conn);

// simpan detail
foreach ($keranjang as $id_produk => $item) {
    $harga  = $item['harga'];
    $jumlah = $item['qty'];
    $subtotal = $harga * $jumlah;

    // ambil nama produk dari DB
    $q = mysqli_query($conn, "SELECT nama_produk FROM produk WHERE id_produk='$id_produk'");
    $p = mysqli_fetch_assoc($q);
    $nama_produk = $p['nama_produk'];

    mysqli_query($conn, "
        INSERT INTO order_detail
        (id_pesanan, id_produk, nama_produk, jumlah, harga, subtotal)
        VALUES
        ('$id_pesanan','$id_produk','$nama_produk','$jumlah','$harga','$subtotal')
    ");
}

// kosongkan keranjang
unset($_SESSION['keranjang']);

header("Location: riwayat_pesanan.php");
exit;
