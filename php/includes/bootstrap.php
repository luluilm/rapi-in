<?php
$config = require __DIR__ . '/../config.php';
date_default_timezone_set($config['timezone']);

if (session_status() !== PHP_SESSION_ACTIVE) {
    session_start();
}

require __DIR__ . '/models.php';

function db(): PDO
{
    static $pdo = null;
    global $config;
    if ($pdo === null) {
        $dsn = "mysql:host={$config['db_host']};port={$config['db_port']};dbname={$config['db_name']};charset=utf8mb4";
        $pdo = new PDO($dsn, $config['db_user'], $config['db_pass'], [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
        ]);
        // Samakan zona waktu MySQL dengan PHP agar CURDATE()/NOW() konsisten.
        $pdo->exec("SET time_zone = '" . date('P') . "'");
    }
    return $pdo;
}

function e($value): string
{
    return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
}

function redirect(string $url): void
{
    header('Location: ' . $url);
    exit;
}

/** Path ke root aplikasi dari halaman saat ini (root atau /admin). */
function root_path(): string
{
    return basename(dirname($_SERVER['SCRIPT_FILENAME'])) === 'admin' ? '../' : '';
}

function require_login(): void
{
    if (empty($_SESSION['user_id'])) {
        redirect(root_path() . 'login.php');
    }
}

function require_admin(): void
{
    if (empty($_SESSION['user_id']) || ($_SESSION['user_role'] ?? '') !== 'admin') {
        redirect(root_path() . 'login.php');
    }
}
