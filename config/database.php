<?php
$host = getenv('DB_HOST') ?: ($_ENV['DB_HOST'] ?? $_SERVER['DB_HOST'] ?? 'localhost');
$user = getenv('DB_USER') ?: ($_ENV['DB_USER'] ?? $_SERVER['DB_USER'] ?? 'root');
$pass = getenv('DB_PASS');
if ($pass === false) {
    $pass = $_ENV['DB_PASS'] ?? $_SERVER['DB_PASS'] ?? '';
}
$db   = getenv('DB_NAME') ?: ($_ENV['DB_NAME'] ?? $_SERVER['DB_NAME'] ?? 'paud_monitoring');
$port = (int) (getenv('DB_PORT') ?: ($_ENV['DB_PORT'] ?? $_SERVER['DB_PORT'] ?? 3306));
$ssl  = getenv('DB_SSL') ?: ($_ENV['DB_SSL'] ?? $_SERVER['DB_SSL'] ?? '');

$conn = mysqli_init();
if (!$conn) {
    die("Koneksi gagal : mysqli_init failed");
}

$flags = 0;
if ($ssl === 'true' || $ssl === '1') {
    mysqli_ssl_set($conn, null, null, null, null, null);
    $flags = MYSQLI_CLIENT_SSL;
}

if (!@mysqli_real_connect($conn, $host, $user, $pass, $db, $port, null, $flags)) {
    die("Koneksi gagal : " . mysqli_connect_error());
}
?>
