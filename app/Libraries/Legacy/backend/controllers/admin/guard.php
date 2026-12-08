<?php
declare(strict_types=1);

require_once dirname(__DIR__, 2) . '/bootstrap.php';

$currentUser = require_active_account_page('login');
$adminRoles = ['admin', 'captain', 'super_admin'];
if (!in_array($currentUser['role_code'] ?? '', $adminRoles, true)) {
    eb_redirect('login');
}

$settingsProfile = barangay_profile_record();
$settingsBarangayName = $settingsProfile['barangay_name'] !== '' ? $settingsProfile['barangay_name'] : 'Barangay Bucana';
$settingsChairmanName = $settingsProfile['chairman'] !== '' ? $settingsProfile['chairman'] : 'Barangay Chairman';
$settingsTerm = (string) $settingsProfile['term'];

if (!isset($esc)) {
    $esc = static function ($value): string {
        return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
    };
}
