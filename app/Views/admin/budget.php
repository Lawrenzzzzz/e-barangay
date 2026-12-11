<?php
declare(strict_types=1);

$currentYear = (int) date('Y');
$initialBudget = get_budget($currentYear);
$budgetsByYear = [];
foreach ($budgetSampleYears as $year => $sample) {
    $year = (int) $year;
    // Current-year figures must come from the live budget so budget actions stay available.
    if ($year >= $currentYear) {
        continue;
    }
    $allocations = array_fill_keys(budget_sectors(), 0.0);
    $disbursements = array_fill_keys(budget_sectors(), 0.0);
    foreach ($sample['budget']['sectors'] ?? [] as $sector) {
        $name = (string) ($sector['name'] ?? '');
        if (array_key_exists($name, $allocations)) {
            $allocations[$name] = (float) ($sector['allocated'] ?? 0);
            $disbursements[$name] = (float) ($sector['disbursed'] ?? 0);
        }
    }
    $budgetsByYear[$year] = [
        'total_budget' => (float) ($sample['budget']['total'] ?? 0),
        'disbursed_total' => (float) ($sample['budget']['disbursed'] ?? 0),
        'allocations' => $allocations,
        'disbursed_allocations' => $disbursements,
        'allocation_locked' => true,
        'is_sample' => true,
    ];
}
if (!isset($budgetsByYear[$currentYear])) {
    $budgetsByYear[$currentYear] = [
        'total_budget' => (float) $initialBudget['total_budget'],
        'disbursed_total' => (float) $initialBudget['disbursed_total'],
        'allocations' => $initialBudget['allocations'],
        'disbursed_allocations' => $initialBudget['disbursed_allocations'],
        'allocation_locked' => (bool) $initialBudget['allocation_locked'],
        'is_sample' => false,
    ];
}
$initialBudget = $budgetsByYear[$currentYear];
$budgetYears = array_keys($budgetsByYear);
sort($budgetYears);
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
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="csrf-token" content="<?= eb_csrf_token() ?>">
    <title>Budget - <?= $esc($settingsBarangayName) ?></title>
    <link rel="icon" type="image/png" href="<?= url('assets/auth/eb-logo-icon.png') ?>">
    <link rel="apple-touch-icon" href="<?= url('assets/auth/eb-logo-icon.png') ?>">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <link rel="stylesheet" href="<?= url('assets/admin/css/style.css') ?>">
</head>
<body class="dashboard-page">
<div class="wrapper">
    <nav id="sidebar">
        <div class="sidebar-header">
            <div class="logo-circle">M</div>
            <div><h6 class="mb-0 fw-bold"><?= $esc($settingsBarangayName) ?></h6><small class="text-muted">Office of the Chairman</small></div>
        </div>
        <ul class="nav flex-column mt-3">
            <li class="nav-item"><a class="nav-link" href="<?= url('admin/dashboard') ?>"><i class="bi bi-grid"></i> Dashboard</a></li>
            <li class="nav-item"><a class="nav-link active" href="<?= url('admin/budget') ?>"><i class="bi bi-wallet2"></i> Budget</a></li>
            <li class="nav-item"><a class="nav-link" href="<?= url('admin/projects') ?>"><i class="bi bi-kanban"></i> Projects</a></li>
            <li class="nav-item"><a class="nav-link" href="<?= url('admin/residents') ?>"><i class="bi bi-people"></i> Residents</a></li>
            <li class="nav-item"><a class="nav-link" href="<?= url('admin/reports') ?>"><i class="bi bi-file-earmark-text"></i> Reports</a></li>
            <li class="nav-item"><a class="nav-link" href="<?= url('admin/attendance') ?>"><i class="bi bi-calendar-check"></i> Attendance</a></li>
            <li class="nav-item"><a class="nav-link" href="<?= url('admin/settings') ?>"><i class="bi bi-gear"></i> Settings</a></li>
        </ul>
        <div class="sidebar-footer">
            <div class="user-card">
                <small class="text-muted d-block mb-1">SIGNED IN AS</small>
                <strong class="d-block"><?= $esc($settingsChairmanName) ?></strong>
                <small class="text-muted">Chairman - Term <?= $esc($settingsTerm) ?></small>
            </div>
            <button class="btn btn-outline-danger btn-sm w-100 mt-2" id="admin-signout" type="button">Sign out</button>
        </div>
    </nav>

    <div id="content">
        <div class="page-header dashboard-hero budget-hero">
            <div class="page-header-title d-flex align-items-center gap-3">
                <button class="btn btn-glass-icon d-lg-none" id="adminSidebarToggle" type="button" aria-label="Toggle menu">
                    <i class="bi bi-list"></i>
                </button>
                <div>
                    <span class="eyebrow">Barangay Administration</span>
                    <h3 class="fw-bold mb-1">Budget</h3>
                    <p class="dashboard-subtitle mb-0">Sector allocations and disbursements - FY <?= $currentYear ?></p>
                </div>
            </div>
            <div class="dashboard-hero-meta">
                <div class="hero-select-group">
                    <label for="budget-year-filter" class="hero-select-label">Fiscal Year</label>
                    <select class="form-select hero-select" id="budget-year-filter" aria-label="Select budget year">
                        <?php foreach ($budgetYears as $year): ?>
                            <option value="<?= $year ?>"<?= $year === $currentYear ? ' selected' : '' ?>><?= $year ?></option>
                        <?php endforeach; ?>
                    </select>
                </div>
                <button class="btn btn-primary-green budget-add-button" id="budget-add-fab" data-add-budget-action type="button" data-bs-target="#addBudgetModal" data-bs-toggle="modal" aria-label="Add budget">
                    <i class="bi bi-plus-lg" aria-hidden="true"></i><span>Add Budget</span>
                </button>
            </div>
        </div>

        <?php require __DIR__ . '/../shared/budget-manager.php'; ?>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js" integrity="sha384-geWF76RCwLtnZ8qwWowPQNguL3RmwHVBC9FhGdlKrxdiJJigb/j/68SIy3Te4Bkz" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.7/dist/chart.umd.min.js" integrity="sha384-vsrfeLOOY6KuIYKDlmVH5UiBmgIdB1oEf7p01YgWHuqmOHfZr374+odEv96n9tNC" crossorigin="anonymous"></script>
<script src="<?= url('assets/admin/js/charts.js') ?>"></script>
<script>window.EB_BASE = <?= json_encode(url('')) ?>;</script>
<script src="<?= url('assets/admin/js/main.js') ?>"></script>
</body>
</html>
