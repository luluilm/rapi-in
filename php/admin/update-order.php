<?php
require __DIR__ . '/../includes/bootstrap.php';
require_admin();

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    redirect('order.php');
}

$orderId = (int) ($_POST['order_id'] ?? 0);
$status = $_POST['status'] ?? '';
$pdo = db();

// 1. Update status order
$ps = $pdo->prepare('UPDATE orders SET status = ? WHERE id = ?');
$ps->execute([$status, $orderId]);

// 2. Ambil pemilik order
$ps = $pdo->prepare('SELECT user_id FROM orders WHERE id = ?');
$ps->execute([$orderId]);
$userId = $ps->fetchColumn();

// 3. Kirim notifikasi ke customer
$messages = [
    '(1) on_progress' => '🚚 Cleaner berangkat!',
    '(2) diproses' => '🧹 Cleaning diproses!',
    '(3) selesai' => '✅ Cleaning selesai!',
];
if ($userId) {
    $ps = $pdo->prepare('INSERT INTO notifications (user_id, order_id, message, is_read, created_at) VALUES (?, ?, ?, 0, NOW())');
    $ps->execute([$userId, $orderId, $messages[$status] ?? '📦 Status pesanan diperbarui']);
}

redirect('order.php');
