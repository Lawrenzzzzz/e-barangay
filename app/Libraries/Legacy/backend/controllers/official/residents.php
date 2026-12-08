<?php
declare(strict_types=1);

require_once dirname(__DIR__, 2) . '/bootstrap.php';
require_once __DIR__ . '/guard.php';

$residentActionNotice = '';
$residentActionError = '';
$residentArchiveDays = function_exists('resident_archive_retention_days') ? resident_archive_retention_days() : 30;

if (($_SERVER['REQUEST_METHOD'] ?? 'GET') === 'POST') {
    $submittedToken = (string) ($_POST['csrf_token'] ?? '');
    $residentSearch = trim((string) ($_POST['q'] ?? ''));
    $residentId = filter_var($_POST['resident_id'] ?? null, FILTER_VALIDATE_INT) ?: 0;

    $action = (string) ($_POST['action'] ?? 'delete');

    if (!hash_equals($csrf, $submittedToken)) {
        $residentActionError = 'Your session security token expired. Please try again.';
    } elseif ($action === 'restore') {
        $result = function_exists('restore_official_resident')
            ? restore_official_resident($residentId)
            : ['ok' => false, 'message' => 'Archive support is not available on this server yet.'];

        if ($result['ok']) {
            $redirectPath = 'official/residents?restored=1';
            if ($residentSearch !== '') {
                $redirectPath .= '&q=' . urlencode($residentSearch);
            }
            eb_redirect($redirectPath);
        }
        $residentActionError = $result['message'];
    } elseif ($action !== 'delete') {
        $residentActionError = 'Unknown resident action.';
    } else {
        $result = delete_official_resident($residentId, (int) current_user_id());

        if ($result['ok']) {
            $redirectPath = 'official/residents?deleted=1';
            if ($residentSearch !== '') {
                $redirectPath .= '&q=' . urlencode($residentSearch);
            }
            eb_redirect($redirectPath);
        }
        $residentActionError = $result['message'];
    }
} else {
    $residentSearch = trim((string) ($_GET['q'] ?? ''));
    if (isset($_GET['deleted'])) {
        $residentActionNotice = 'Resident moved to the archive and can be restored within '
            . $residentArchiveDays . ' days.';
    }
    if (isset($_GET['restored'])) {
        $residentActionNotice = 'Resident restored from the archive successfully.';
    }
}

if (function_exists('purge_expired_archived_residents')) {
    try {
        purge_expired_archived_residents();
    } catch (Throwable $exception) {
        log_line('app.log', $exception->getMessage() . ' @ ' . $exception->getFile() . ':' . $exception->getLine());
    }
}

$residents = list_official_residents($residentSearch);
$archivedResidents = function_exists('list_archived_official_residents')
    ? list_archived_official_residents($residentSearch)
    : [];
$residentStats = official_resident_stats();
