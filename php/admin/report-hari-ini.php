<?php
require __DIR__ . '/../includes/bootstrap.php';
require_admin();

$rows = db()->query('SELECT nama_layanan, jenis_layanan, durasi, harga FROM orders WHERE DATE(created_at) = CURDATE()')->fetchAll();
$totalPendapatan = array_sum(array_column($rows, 'harga'));
?>
<!DOCTYPE html>
<html lang="id">
<head>
<meta charset="UTF-8">
<title>Laporan Order Hari Ini - rapi.in</title>
<style>
    body { font-family: Helvetica, Arial, sans-serif; margin: 40px; color: #222; }
    h1 { text-align: center; font-size: 20px; margin-bottom: 4px; }
    table { width: 100%; border-collapse: collapse; margin-top: 16px; }
    th, td { border: 1px solid #999; padding: 8px; }
    th { background: #d3d3d3; text-align: center; }
    .summary { margin-top: 20px; font-weight: bold; }
    .actions { margin-top: 24px; }
    @media print { .actions { display: none; } }
</style>
</head>
<body>
<h1>LAPORAN ORDER HARI INI</h1>
<p>Tanggal: <?= date('Y-m-d') ?></p>

<table>
    <tr><th>Nama Layanan</th><th>Jenis Layanan</th><th>Durasi (jam)</th><th>Total Biaya</th></tr>
    <?php foreach ($rows as $r): ?>
    <tr>
        <td><?= e($r['nama_layanan']) ?></td>
        <td><?= e($r['jenis_layanan']) ?></td>
        <td><?= (int) $r['durasi'] ?></td>
        <td>Rp <?= (int) $r['harga'] ?></td>
    </tr>
    <?php endforeach; ?>
</table>

<p class="summary">Total Order: <?= count($rows) ?><br>Total Pendapatan: Rp <?= $totalPendapatan ?></p>

<div class="actions">
    <button onclick="window.print()">Cetak / Simpan PDF</button>
    <a href="dashboard.php">Kembali ke Dashboard</a>
</div>
<script>window.addEventListener('load', () => window.print());</script>
</body>
</html>
