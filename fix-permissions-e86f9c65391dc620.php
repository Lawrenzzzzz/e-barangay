<?php

header('Content-Type: text/plain; charset=utf-8');

$token = '1f1465b716de0fc7d4e9a161a3047895';

if (! isset($_GET['token'], $_GET['run']) || ! is_string($_GET['token']) || ! hash_equals($token, $_GET['token']) || $_GET['run'] !== '1') {
    http_response_code(403);
    exit('Forbidden');
}

$dirs = [
    'writable',
    'writable/cache',
    'writable/debugbar',
    'writable/logs',
    'writable/session',
    'writable/uploads',
];

$mode = 0755;

foreach ($dirs as $dir) {
    $path = __DIR__ . DIRECTORY_SEPARATOR . str_replace('/', DIRECTORY_SEPARATOR, $dir);

    if (! is_dir($path) && ! mkdir($path, $mode, true)) {
        echo "FAIL missing: {$dir}\n";
        continue;
    }

    clearstatcache(true, $path);

    if (chmod($path, $mode)) {
        echo "OK: {$dir}\n";
    } else {
        echo "FAIL chmod: {$dir}\n";
    }
}

if (is_file(__FILE__)) {
    @unlink(__FILE__);
}

echo "Done. If this file is still present, delete it manually.\n";
