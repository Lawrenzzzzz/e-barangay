<?php
declare(strict_types=1);

$ageGroups = [
    '0-17 yrs' => (int) $residentDemographics['age_0_17'],
    '18-34 yrs' => (int) $residentDemographics['age_18_34'],
    '35-59 yrs' => (int) $residentDemographics['age_35_59'],
    '60+ yrs' => (int) $residentDemographics['age_60_plus'],
];
$totalResidents = max(1, (int) $residentDemographics['total']);
$ageShares = [];
foreach ($ageGroups as $label => $count) {
    $ageShares[$label] = round(($count / $totalResidents) * 100, 1);
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Residents - <?= $esc($settingsBarangayName) ?></title>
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
    <!-- SIDEBAR -->
    <nav id="sidebar">
        <div class="sidebar-header">
            <div class="logo-circle">M</div>
            <div><h6 class="mb-0 fw-bold"><?= $esc($settingsBarangayName) ?></h6><small class="text-muted">Office of the Chairman</small></div>
        </div>
        <ul class="nav flex-column mt-3">
            <li class="nav-item"><a class="nav-link" href="<?= url('admin/dashboard') ?>"><i class="bi bi-grid"></i> Dashboard</a></li>
            <li class="nav-item"><a class="nav-link" href="<?= url('admin/budget') ?>"><i class="bi bi-wallet2"></i> Budget</a></li>
            <li class="nav-item"><a class="nav-link" href="<?= url('admin/projects') ?>"><i class="bi bi-kanban"></i> Projects</a></li>
            <!-- ACTIVE CLASS MOVED HERE -->
            <li class="nav-item"><a class="nav-link active" href="<?= url('admin/residents') ?>"><i class="bi bi-people"></i> Residents</a></li>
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

    <!-- MAIN CONTENT -->
    <div id="content">
        <div class="page-header dashboard-hero residents-hero">
            <div class="page-header-title d-flex align-items-center gap-3">
                <button class="btn btn-glass-icon d-lg-none" id="adminSidebarToggle" type="button" aria-label="Toggle menu">
                    <i class="bi bi-list"></i>
                </button>
                <div>
                    <span class="eyebrow">Barangay Administration</span>
                    <h3 class="fw-bold mb-1">Residents</h3>
                    <p class="dashboard-subtitle mb-0">Population &amp; Demographic Statistics</p>
                </div>
            </div>
            <div class="dashboard-hero-meta">
                <div class="hero-select-group">
                    <label for="residents-year" class="hero-select-label">Population Year</label>
                    <select id="residents-year" class="form-select hero-select residents-year-select" aria-label="Select population year">
                        <?php
                        $residentYears = array_keys($residentSampleYears);
                        sort($residentYears);
                        if ($residentYears === []) {
                            $residentYears = [(int) date('Y') - 2, (int) date('Y') - 1, (int) date('Y')];
                        }
                        ?>
                        <?php foreach ($residentYears as $year): ?>
                            <option value="<?= $year ?>"<?= (int) $year === (int) date('Y') ? ' selected' : '' ?>><?= $year ?></option>
                        <?php endforeach; ?>
                    </select>
                </div>
            </div>
        </div>

        <!-- RESIDENTS SPECIFIC CONTENT -->
        <div class="row g-3 mb-4 admin-stats-scroll">
            <div class="col-md-4">
                <div class="card kpi-card h-100"><div class="card-body">
                    <div class="kpi-icon"><i class="bi bi-people"></i></div>
                    <div class="kpi-title">Total Residents</div>
                    <div class="kpi-value" id="kpi-total-residents"><?= number_format($residentDemographics['total']) ?></div>
                    <div class="kpi-sub">Active resident records</div>
                </div></div>
            </div>
            <div class="col-md-4">
                <div class="card kpi-card h-100"><div class="card-body">
                    <div class="kpi-icon"><i class="bi bi-person-check"></i></div>
                    <div class="kpi-title">Eligible Voters</div>
                    <div class="kpi-value" id="kpi-voters"><?= number_format($residentDemographics['voters']) ?></div>
                    <div class="kpi-sub" id="kpi-voter-pct"><?= number_format($residentDemographics['voter_pct'], 1) ?>% of residents (18+)</div>
                </div></div>
            </div>
            <div class="col-md-4">
                <div class="card kpi-card h-100"><div class="card-body">
                    <div class="kpi-icon"><i class="bi bi-person-plus"></i></div>
                    <div class="kpi-title">New This Month</div>
                    <div class="kpi-value" id="kpi-new-month"><?= number_format($residentDemographics['new_this_month']) ?></div>
                    <div class="kpi-sub">Registrations this month</div>
                </div></div>
            </div>
        </div>

        <div class="row g-3 mb-4">
            <div class="col-lg-8">
                <div class="card h-100">
                    <div class="card-header d-flex align-items-center justify-content-between">
                        <span><i class="bi bi-graph-up me-2 text-success"></i>Population Trend</span>
                        <span class="badge badge-soft text-uppercase">Growth overview</span>
                    </div>
                    <div class="card-body">
                        <div style="height: 280px;"><canvas id="residentsLineChart"></canvas></div>
                    </div>
                </div>
            </div>
            <div class="col-lg-4">
                <div class="card h-100">
                    <div class="card-header d-flex align-items-center justify-content-between">
                        <span><i class="bi bi-pie-chart me-2 text-success"></i>Demographic Snapshot</span>
                    </div>
                    <div class="card-body">
                        <div class="gender-split-cards mb-3">
                            <div class="gender-split-card gender-male">
                                <span class="gender-dot"></span>
                                <div>
                                    <div class="small fw-semibold">Male</div>
                                    <div class="fw-bold"><span id="gender-male-pct"><?= $residentDemographics['male_pct'] ?></span>%</div>
                                </div>
                            </div>
                            <div class="gender-split-card gender-female">
                                <span class="gender-dot"></span>
                                <div>
                                    <div class="small fw-semibold">Female</div>
                                    <div class="fw-bold"><span id="gender-female-pct"><?= $residentDemographics['female_pct'] ?></span>%</div>
                                </div>
                            </div>
                        </div>
                        <div class="progress gender-progress mb-4" style="height: 12px;">
                            <div class="progress-bar bg-primary" id="gender-male-bar" style="width: <?= $residentDemographics['male_pct'] ?>%"></div>
                            <div class="progress-bar bg-danger" id="gender-female-bar" style="width: <?= $residentDemographics['female_pct'] ?>%"></div>
                        </div>

                        <div class="age-distribution">
                            <div class="age-row">
                                <div class="age-row-head"><span>0-17 yrs</span><strong id="age-0-17"><?= number_format($residentDemographics['age_0_17']) ?></strong></div>
                                <div class="progress age-progress"><div class="progress-bar" id="age-0-17-bar" style="width: <?= $ageShares['0-17 yrs'] ?>%"></div></div>
                            </div>
                            <div class="age-row">
                                <div class="age-row-head"><span>18-34 yrs</span><strong id="age-18-34"><?= number_format($residentDemographics['age_18_34']) ?></strong></div>
                                <div class="progress age-progress"><div class="progress-bar" id="age-18-34-bar" style="width: <?= $ageShares['18-34 yrs'] ?>%"></div></div>
                            </div>
                            <div class="age-row">
                                <div class="age-row-head"><span>35-59 yrs</span><strong id="age-35-59"><?= number_format($residentDemographics['age_35_59']) ?></strong></div>
                                <div class="progress age-progress"><div class="progress-bar" id="age-35-59-bar" style="width: <?= $ageShares['35-59 yrs'] ?>%"></div></div>
                            </div>
                            <div class="age-row mb-0">
                                <div class="age-row-head"><span>60+ yrs</span><strong id="age-60-plus"><?= number_format($residentDemographics['age_60_plus']) ?></strong></div>
                                <div class="progress age-progress"><div class="progress-bar" id="age-60-plus-bar" style="width: <?= $ageShares['60+ yrs'] ?>%"></div></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js" integrity="sha384-geWF76RCwLtnZ8qwWowPQNguL3RmwHVBC9FhGdlKrxdiJJigb/j/68SIy3Te4Bkz" crossorigin="anonymous"></script>
<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.7/dist/chart.umd.min.js" integrity="sha384-vsrfeLOOY6KuIYKDlmVH5UiBmgIdB1oEf7p01YgWHuqmOHfZr374+odEv96n9tNC" crossorigin="anonymous"></script>
<script>window.RESIDENT_TREND = <?= json_encode($residentPopulationTrend, JSON_UNESCAPED_SLASHES) ?>;</script>
<script>window.RESIDENT_YEAR_DATA = <?= json_encode($residentSampleYears, JSON_HEX_TAG | JSON_HEX_APOS | JSON_HEX_QUOT | JSON_HEX_AMP | JSON_UNESCAPED_SLASHES | JSON_UNESCAPED_UNICODE) ?>;</script>
<script src="<?= url('assets/admin/js/charts.js') ?>"></script>
<script>window.EB_BASE = <?= json_encode(url('')) ?>;</script>
<script src="<?= url('assets/admin/js/main.js') ?>"></script>
</body>
</html>