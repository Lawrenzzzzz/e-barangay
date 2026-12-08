<?php
declare(strict_types=1);

require_once dirname(__DIR__, 2) . '/bootstrap.php';
require_once __DIR__ . '/guard.php';

if (!can((int) current_user_id(), PERMISSION_MANAGE_BUDGET)) {
    eb_redirect('official/dashboard');
}

$currentYear = (int) date('Y');
$initialBudget = get_budget($currentYear);
$sectorColors = [
    'Infrastructure' => '#198754',
    'Healthcare' => '#dc3545',
    'Education' => '#ffc107',
    'Social Services' => '#0d6efd',
    'Disaster and P&O' => '#6c757d',
];
$formatMoney = static fn (float $amount): string => '₱' . number_format($amount, 0);
$formatShort = static function (float $amount): string {
    if ($amount >= 1000000) {
        return '₱' . rtrim(rtrim(number_format($amount / 1000000, 1), '0'), '.') . 'M';
    }

    return '₱' . number_format($amount, 0);
};
