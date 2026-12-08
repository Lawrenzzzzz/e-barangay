<?php
declare(strict_types=1);

require_once dirname(__DIR__) . '/bootstrap.php';

try {
    if (($_SERVER['REQUEST_METHOD'] ?? 'GET') !== 'GET') {
        json_error('Method not allowed.', 405);
    }

    $stats = public_landing_resident_stats();

    json_response([
        'ok' => true,
        'stats' => [
            'total' => (int) $stats['total'],
            'voters' => (int) $stats['voters'],
        ],
    ]);
} catch (Throwable $exception) {
    log_line('app.log', $exception->getMessage() . ' @ ' . $exception->getFile() . ':' . $exception->getLine());
    json_error('Unable to load public statistics right now.', 500);
}
