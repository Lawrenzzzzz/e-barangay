<?php
declare(strict_types=1);

if (defined('EB_LEGACY_BOOTSTRAPPED')) {
    return;
}

define('EB_LEGACY_BOOTSTRAPPED', true);

date_default_timezone_set('Asia/Manila');

define('APP_ROOT', ROOTPATH);
define('APP_BACKEND', __DIR__);
define('APP_STORAGE', __DIR__ . '/storage');
define('APP_UPLOADS', FCPATH . 'assets' . DIRECTORY_SEPARATOR . 'uploads' . DIRECTORY_SEPARATOR . 'avatars');

$appConfig = config('App');
$baseUrlPath = (string) (parse_url((string) $appConfig->baseURL, PHP_URL_PATH) ?: '/');
$basePath = '/' . trim(str_replace('\\', '/', $baseUrlPath), '/');
$basePath = $basePath === '/' ? '' : rtrim($basePath, '/');
define('BASE_PATH', $basePath);

$environment = defined('ENVIRONMENT') ? ENVIRONMENT : 'production';
$appEnv = env('APP_ENV', $environment);
define('APP_ENV', is_string($appEnv) && $appEnv !== '' ? $appEnv : (string) $environment);

$configuredAppUrl = env('APP_URL', '');
$appUrl = is_string($configuredAppUrl) && $configuredAppUrl !== ''
    ? $configuredAppUrl
    : (string) $appConfig->baseURL;
define('APP_URL', rtrim($appUrl, '/'));

$appKey = env('APP_KEY', '');
if (!is_string($appKey) || strlen($appKey) < 32 || $appKey === 'insecure-development-key') {
    if (APP_ENV === 'production') {
        throw new RuntimeException('APP_KEY must be set to a strong random value in production.');
    }
    $appKey = bin2hex(random_bytes(32));
}
define('APP_KEY', $appKey);

$logDir = APP_STORAGE . '/logs';
if (!is_dir($logDir)) {
    @mkdir($logDir, 0775, true);
}
error_reporting(E_ALL);
@ini_set('log_errors', '1');
@ini_set('error_log', $logDir . '/php-error.log');
if (APP_ENV === 'production') {
    @ini_set('display_errors', '0');
    @ini_set('display_startup_errors', '0');
} else {
    @ini_set('display_errors', '1');
    @ini_set('display_startup_errors', '1');
}

if (! function_exists('is_https_request')) {
    function is_https_request(): bool
    {
        $https = $_SERVER['HTTPS'] ?? '';
        if (is_string($https) && $https !== '' && strtolower($https) !== 'off') {
            return true;
        }
        $forwarded = $_SERVER['HTTP_X_FORWARDED_PROTO'] ?? '';
        if (is_string($forwarded) && $forwarded !== '') {
            return strtolower(trim(explode(',', $forwarded)[0])) === 'https';
        }

        return false;
    }
}

if (session_status() !== PHP_SESSION_ACTIVE) {
    $secure = is_https_request();
    @ini_set('session.sid_bits_per_character', '4');
    @ini_set('session.sid_length', '32');
    session_name('ebarangay_session');
    ini_set('session.use_strict_mode', '1');
    ini_set('session.gc_maxlifetime', '28800');
    session_set_cookie_params([
        'lifetime' => 28800,
        'path'     => '/',
        'httponly' => true,
        'samesite' => 'Lax',
        'secure'   => $secure,
    ]);
    session_start();
}

$composerAutoload = ROOTPATH . 'vendor/autoload.php';
if (is_file($composerAutoload)) {
    require_once $composerAutoload;
}

$legacyLibraries = [
    'helpers.php',
    'db.php',
    'mailer.php',
    'auth.php',
    'permissions.php',
    'documents.php',
    'payments.php',
    'blotter.php',
    'residents.php',
    'reports.php',
    'announcements.php',
    'budgets.php',
    'projects.php',
    'dashboard.php',
    'settings.php',
    'attendance.php',
];

foreach ($legacyLibraries as $library) {
    require_once __DIR__ . '/lib/' . $library;
}
