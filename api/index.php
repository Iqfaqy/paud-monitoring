<?php
declare(strict_types=1);

if (ob_get_level() === 0) {
    ob_start();
}

$rootDir = realpath(dirname(__DIR__));
if ($rootDir === false) {
    http_response_code(500);
    echo 'Internal Server Error: root directory not found.';
    exit;
}

require_once $rootDir . '/config/session_handler.php';
register_vercel_session_handler();

$rawUri   = $_SERVER['REQUEST_URI'] ?? '/';
$rawPath  = parse_url($rawUri, PHP_URL_PATH);
$reqPath  = rawurldecode(is_string($rawPath) ? $rawPath : '/');

if (strpos($reqPath, "\0") !== false || strpos($reqPath, '..') !== false) {
    http_response_code(400);
    echo 'Bad Request';
    exit;
}

$relPath = ltrim($reqPath, '/');

// Blokir akses langsung ke folder/file sensitif
$blockedPrefixes = ['api/', 'config/', 'cron/', 'templates/', 'vendor/'];
foreach ($blockedPrefixes as $prefix) {
    if (str_starts_with($relPath, $prefix) || rtrim($relPath, '/') === rtrim($prefix, '/')) {
        http_response_code(403);
        echo 'Forbidden';
        exit;
    }
}

if (
    preg_match('#(^|/)\.#', $relPath) ||
    preg_match('#\.(sql|lock|json|md|txt|bat|log|env)$#i', $relPath)
) {
    http_response_code(403);
    echo 'Forbidden';
    exit;
}

// Resolusi path target
if ($relPath === '') {
    $candidate = $rootDir . '/index.php';
    $scriptUrl = '/index.php';
} else {
    $candidate = $rootDir . '/' . $relPath;
    $scriptUrl = '/' . $relPath;
}

if (is_dir($candidate)) {
    if (!str_ends_with($reqPath, '/')) {
        $query = $_SERVER['QUERY_STRING'] ?? '';
        $dest  = $reqPath . '/' . ($query !== '' ? '?' . $query : '');
        header('Location: ' . $dest, true, 301);
        exit;
    }
    $candidate = rtrim($candidate, '/\\') . '/index.php';
    $scriptUrl = rtrim($scriptUrl, '/') . '/index.php';
}

$realTarget = realpath($candidate);
if ($realTarget === false || !str_starts_with($realTarget, $rootDir) || !is_file($realTarget)) {
    http_response_code(404);
    echo '404 Not Found';
    exit;
}

$ext = strtolower(pathinfo($realTarget, PATHINFO_EXTENSION));

// Fallback penyajian file statis jika tidak tertangani route statis
if ($ext !== 'php') {
    $mimeTypes = [
        'css'   => 'text/css; charset=utf-8',
        'js'    => 'application/javascript; charset=utf-8',
        'png'   => 'image/png',
        'jpg'   => 'image/jpeg',
        'jpeg'  => 'image/jpeg',
        'gif'   => 'image/gif',
        'svg'   => 'image/svg+xml',
        'webp'  => 'image/webp',
        'ico'   => 'image/x-icon',
        'pdf'   => 'application/pdf',
        'woff'  => 'font/woff',
        'woff2' => 'font/woff2',
        'ttf'   => 'font/ttf',
        'eot'   => 'application/vnd.ms-fontobject',
    ];
    if (!isset($mimeTypes[$ext])) {
        http_response_code(403);
        echo 'Forbidden';
        exit;
    }
    header('Content-Type: ' . $mimeTypes[$ext]);
    header('Content-Length: ' . filesize($realTarget));
    readfile($realTarget);
    exit;
}

// Set environment server agar include relatif & auth.php bekerja seperti di Apache/XAMPP
$_SERVER['SCRIPT_FILENAME'] = $realTarget;
$_SERVER['SCRIPT_NAME']     = $scriptUrl;
$_SERVER['PHP_SELF']        = $scriptUrl;

chdir(dirname($realTarget));

// Bersihkan variabel router sebelum mengeksekusi target di global scope
unset($rootDir, $rawUri, $rawPath, $reqPath, $relPath, $blockedPrefixes, $prefix, $candidate, $scriptUrl, $ext, $mimeTypes);

require $realTarget;
