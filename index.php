<?php
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

if (isset($_SESSION['login'], $_SESSION['role'])) {
    $dashboards = [
        'admin'     => 'admin/dashboard.php',
        'guru'      => 'guru/dashboard.php',
        'orang_tua' => 'orangtua/dashboard.php',
    ];
    if (isset($dashboards[$_SESSION['role']])) {
        header('Location: ' . $dashboards[$_SESSION['role']]);
        exit;
    }
}

header('Location: auth/login.php');
exit;
