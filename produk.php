<?php
session_start();
if (!isset($_SESSION['id_user'])) {
    header("Location: login.php");
    exit;
}

include "koneksi.php";
$nama_toko = "U & I Beauty";

// ============================
// DATA PROFIL USER (NAVBAR)
// ============================
$id_user = $_SESSION['id_user'];
$qUser = mysqli_query($conn, "SELECT username, photo FROM user WHERE id_user='$id_user'");
$user = mysqli_fetch_assoc($qUser);

$nama_user = $user['username'];
$foto_user = !empty($user['photo']) 
    ? "uploads/".$user['photo'] 
    : "uploads/default.png";

// ============================
// DATA PRODUK
// ============================
$makeup   = mysqli_query($conn, "SELECT * FROM produk WHERE kategori='Makeup'");
$skincare = mysqli_query($conn, "SELECT * FROM produk WHERE kategori='Skincare'");
?>
<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<title>Produk | <?= $nama_toko ?></title>
<meta name="viewport" content="width=device-width, initial-scale=1">

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
:root{
    --pink-main: #ec4899;
    --pink-dark: #db2777;
}

.bg-pink{
    background-color: var(--pink-main) !important;
}

.text-pink{
    color: var(--pink-main) !important;
}

.btn-pink{
    background-color: var(--pink-main);
    border: none;
    color: #fff;
}

.btn-pink:hover{
    background-color: var(--pink-dark);
}

.card-produk img{
    height: 160px;
    object-fit: cover;
}

.card-produk{
    border-radius: 16px;
}
</style>
</head>

<body class="bg-light">

<!-- ================= NAVBAR ================= -->
<nav class="navbar bg-pink shadow-sm">
  <div class="container d-flex justify-content-between align-items-center">

    <a class="navbar-brand text-white fw-bold"><?= $nama_toko ?></a>

    <div class="d-flex align-items-center gap-3">
      <a href="keranjang.php" class="btn btn-light fw-semibold">🛒 Keranjang</a>

      <!-- PROFIL USER -->
      <div class="dropdown">
        <a href="#" class="d-flex align-items-center text-white text-decoration-none dropdown-toggle"
           data-bs-toggle="dropdown">
          <img src="<?= $foto_user ?>" width="36" height="36"
               class="rounded-circle me-2" style="object-fit:cover;">
          <span class="fw-semibold"><?= $nama_user ?></span>
        </a>

        <ul class="dropdown-menu dropdown-menu-end shadow">
          <li><a class="dropdown-item" href="profil.php">👤 Profil Saya</a></li>
          <li><a class="dropdown-item" href="riwayat_pesanan.php">📦 Riwayat Pesanan</a></li>
          <li><hr class="dropdown-divider"></li>
          <li><a class="dropdown-item text-danger" href="logout.php">🚪 Logout</a></li>
        </ul>
      </div>
    </div>

  </div>
</nav>

<!-- ================= HEADER ================= -->
<div class="bg-pink text-white text-center py-5 mb-4">
    <h3 class="fw-bold mb-1">Produk Kami</h3>
    <p class="mb-0">Produk kecantikan pilihan terbaik</p>
</div>

<div class="container pb-5">

<!-- ================= MAKEUP ================= -->
<h5 class="fw-bold text-pink mb-3">💄 Makeup</h5>
<div class="row g-3 mb-5">
<?php while($p = mysqli_fetch_assoc($makeup)): ?>
<div class="col-lg-2 col-md-4 col-sm-6">
  <div class="card card-produk h-100 shadow-sm">
    <img src="img/<?= $p['gambar'] ?>" class="card-img-top">
    <div class="card-body text-center p-2">
      <h6 class="fw-semibold small mb-1"><?= $p['nama_produk'] ?></h6>
      <p class="text-pink fw-bold small mb-2">
        Rp <?= number_format($p['harga'],0,',','.') ?>
      </p>

      <form action="tambah_keranjang.php" method="post">
        <input type="hidden" name="id_produk" value="<?= $p['id_produk'] ?>">
        <input type="hidden" name="qty" value="1">
        <button class="btn btn-pink btn-sm w-100">Beli</button>
      </form>
    </div>
  </div>
</div>
<?php endwhile; ?>
</div>

<!-- ================= SKINCARE ================= -->
<h5 class="fw-bold text-pink mb-3">🧴 Skincare</h5>
<div class="row g-3">
<?php while($p = mysqli_fetch_assoc($skincare)): ?>
<div class="col-lg-2 col-md-4 col-sm-6">
  <div class="card card-produk h-100 shadow-sm">
    <img src="img/<?= $p['gambar'] ?>" class="card-img-top">
    <div class="card-body text-center p-2">
      <h6 class="fw-semibold small mb-1"><?= $p['nama_produk'] ?></h6>
      <p class="text-pink fw-bold small mb-2">
        Rp <?= number_format($p['harga'],0,',','.') ?>
      </p>

      <form action="tambah_keranjang.php" method="post">
        <input type="hidden" name="id_produk" value="<?= $p['id_produk'] ?>">
        <input type="hidden" name="qty" value="1">
        <button class="btn btn-pink btn-sm w-100">Beli</button>
      </form>
    </div>
  </div>
</div>
<?php endwhile; ?>
</div>

</div>

<!-- ================= JS ================= -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
