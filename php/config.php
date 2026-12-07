<?php
/*
 * Konfigurasi database.
 * Default: XAMPP lokal. Untuk hosting (misalnya InfinityFree), ganti nilai di bawah
 * sesuai data MySQL dari control panel hosting.
 */
return [
    'db_host' => getenv('DB_HOST') ?: 'localhost',
    'db_port' => getenv('DB_PORT') ?: '3306',
    'db_name' => getenv('DB_NAME') ?: 'db_rapiin',
    'db_user' => getenv('DB_USER') ?: 'root',
    'db_pass' => getenv('DB_PASS') ?: '',
    'timezone' => 'Asia/Jakarta',
];
