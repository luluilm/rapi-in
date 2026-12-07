<?php
require __DIR__ . '/../includes/bootstrap.php';
require_admin();

// Order & notifikasi milik user ikut terhapus (ON DELETE CASCADE).
$ps = db()->prepare('DELETE FROM users WHERE id = ?');
$ps->execute([(int) ($_GET['id'] ?? 0)]);
redirect('users.php');
