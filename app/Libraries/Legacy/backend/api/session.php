<?php
declare(strict_types=1);

require_once dirname(__DIR__) . '/bootstrap.php';

try {
    $user = active_account();

    json_response([
        'ok' => true,
        'authenticated' => $user !== null,
        'csrf' => eb_csrf_token(),
        'user' => $user,
    ]);
} catch (Throwable $exception) {
    log_line('app.log', $exception->getMessage() . ' @ ' . $exception->getFile() . ':' . $exception->getLine());
    json_error('Unable to load your session.', 500);
}
