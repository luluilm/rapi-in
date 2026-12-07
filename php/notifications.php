<?php
require __DIR__ . '/includes/bootstrap.php';

header('Content-Type: application/json; charset=UTF-8');

if (empty($_SESSION['user_id'])) {
    echo '[]';
    exit;
}

$ps = db()->prepare('SELECT message, created_at FROM notifications WHERE user_id = ? ORDER BY created_at DESC');
$ps->execute([$_SESSION['user_id']]);
echo json_encode($ps->fetchAll(), JSON_UNESCAPED_UNICODE);
