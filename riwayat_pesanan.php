<?php
session_start();
include 'koneksi.php';

if (!isset($_SESSION['id_user'])) {
    header("Location: login.php");
    exit;
}

$id_user = $_SESSION['id_user'];

// Ambil data pesanan user
$pesanan = mysqli_query($conn, "
    SELECT * FROM pesanan 
    WHERE id_user='$id_user' 
    ORDER BY tanggal DESC
");
?>

<!DOCTYPE html>
<html lang="id">
<head >
<meta charset="UTF-8">
<title>Riwayat Pesanan</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<style>
.badge-pink {
    background-color: #e83e8c;
    color: #fff;
}
</style>

</head>

<body class="bg-light">

<div class="container py-5">

  <!-- Tombol Kembali di atas kanan -->
  <div class="d-flex justify-content-end mb-3">
      <a href="produk.php" class="btn btn-secondary">
          ⬅ Kembali
      </a>
  </div>
  <h4 class="fw-bold mb-4">📦 Riwayat Pesanan</h4>

  <?php if (mysqli_num_rows($pesanan) == 0): ?>
    <div class="alert alert-warning">
      Belum ada pesanan.
    </div>
  <?php endif; ?>

  <?php while ($p = mysqli_fetch_assoc($pesanan)): ?>
    <div class="card mb-3 shadow-sm">
      <div class="card-body">

        <div class="d-flex justify-content-between">
          <div>
            <b>ID Pesanan:</b> #<?= $p['id_pesanan'] ?><br>
            <small class="text-muted">
              <?= date('d M Y H:i', strtotime($p['tanggal'])) ?>
            </small>
          </div>
          <span class="badge badge-pink px-2 py-2">
    <?= $p['status'] ?>
</span>

        </div>

        <hr>

        <ul class="list-group list-group-flush">
          <?php
          $detail = mysqli_query($conn, "
              SELECT * FROM order_detail
              WHERE id_pesanan='".$p['id_pesanan']."'
          ");
          while ($d = mysqli_fetch_assoc($detail)):
          ?>
            <li class="list-group-item d-flex justify-content-between">
              <?= $d['nama_produk'] ?> (x<?= $d['jumlah'] ?>)
              <span>Rp <?= number_format($d['harga']*$d['jumlah'],0,',','.') ?></span>
            </li>
          <?php endwhile; ?>
        </ul>

        <hr>
        <div class="text-end fw-bold text-danger">
          Total: Rp <?= number_format($p['total'],0,',','.') ?>
        </div>

      </div>
    </div>
  <?php endwhile; ?>

  <a href="produk.php" class="btn btn-secondary mt-3">⬅ Kembali</a>
</div>

</body>
</html>
