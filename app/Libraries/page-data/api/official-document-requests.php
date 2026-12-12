<?php
declare(strict_types=1);

require_once dirname(__DIR__) . '/bootstrap.php';

try {
    $userId = require_login_json();
    $account = account_details($userId);
    $officialRoles = ['official', 'staff', 'kagawad', 'secretary', 'treasurer', 'admin', 'captain', 'super_admin'];

    if ($account === null || !in_array($account['role_code'] ?? '', $officialRoles, true)) {
        json_error('You do not have permission to manage document requests.', 403);
    }

    if (($_SERVER['REQUEST_METHOD'] ?? 'GET') !== 'GET') {
        json_error('Method not allowed.', 405);
    }

    $tab = document_request_tab((string) ($_GET['status'] ?? 'all'));
    $search = trim((string) ($_GET['q'] ?? ''));
    $limit = isset($_GET['limit']) ? (int) $_GET['limit'] : 200;

    $requests = list_official_document_requests($tab, $search, $limit);

    $esc = static function ($value): string {
        return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
    };
    $csrf = eb_csrf_token();

    $documentRequests = $requests;
    $documentRequestTab = $tab;
    $documentRequestSearch = $search;
    $documentRequestArchived = $tab === 'archived';
    $documentRequestReceiptDate = date('M j, Y g:i A');

    $officialFullName = trim((string) ($account['full_name'] ?? ''));
    if ($officialFullName === '') {
        $officialFullName = trim((string) ($account['email'] ?? '')) ?: 'Barangay Official';
    }

    ob_start();
    require dirname(APP_BACKEND, 2) . '/Views/official/partials/document-requests-results.php';
    $html = (string) ob_get_clean();

    json_response([
        'ok' => true,
        'html' => $html,
        'count' => count($requests),
        'status' => $tab,
        'search' => $search,
    ]);
} catch (Throwable $exception) {
    log_line('app.log', $exception->getMessage() . ' @ ' . $exception->getFile() . ':' . $exception->getLine());
    json_error('Unable to search document requests right now. Please try again.', 500);
}
