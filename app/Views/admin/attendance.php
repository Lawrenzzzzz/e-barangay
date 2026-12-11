<?php
declare(strict_types=1);

$attendanceInitials = static function (string $name): string {
    $parts = preg_split('/\s+/', trim($name)) ?: [];
    $letters = '';
    foreach ($parts as $part) {
        if ($part === '') {
            continue;
        }
        $letters .= strtoupper(substr($part, 0, 1));
        if (strlen($letters) >= 2) {
            break;
        }
    }
    return $letters !== '' ? $letters : 'O';
};
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="csrf-token" content="<?= $esc($settingsCsrf) ?>">
    <title>Attendance - <?= $esc($settingsBarangayName) ?></title>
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
            <li class="nav-item"><a class="nav-link" href="<?= url('admin/residents') ?>"><i class="bi bi-people"></i> Residents</a></li>
            <li class="nav-item"><a class="nav-link" href="<?= url('admin/reports') ?>"><i class="bi bi-file-earmark-text"></i> Reports</a></li>
            <li class="nav-item"><a class="nav-link active" href="<?= url('admin/attendance') ?>"><i class="bi bi-calendar-check"></i> Attendance</a></li>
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
        <div class="page-header dashboard-hero">
            <div class="page-header-title d-flex align-items-center gap-3">
                <button class="btn btn-glass-icon d-lg-none" id="adminSidebarToggle" type="button" aria-label="Toggle menu">
                    <i class="bi bi-list"></i>
                </button>
                <div>
                    <span class="eyebrow">Barangay Administration</span>
                    <h3 class="fw-bold mb-1">Attendance</h3>
                    <p class="dashboard-subtitle mb-0">Hours worked by each barangay official</p>
                </div>
            </div>
            <form method="get" class="dashboard-hero-meta align-items-end">
                <div class="d-flex flex-column gap-1">
                    <input type="hidden" id="attendance-date" name="date" value="<?= $esc($attendanceDateInput) ?>">
                    <span class="hero-chip" id="attendance-date-display"><i class="bi bi-calendar3"></i> <?= $esc($attendanceDateLabel) ?></span>
                </div>
                <div class="d-flex flex-column gap-1">
                    <label for="attendance-official" class="dashboard-subtitle small fw-semibold mb-0">Official</label>
                    <select class="form-select form-select-sm hero-select" id="attendance-official" name="official" onchange="this.form.submit()" style="min-width:180px;">
                        <option value="">All officials</option>
                        <?php foreach ($attendanceOfficialOptions as $officialOption): ?>
                            <option value="<?= (int) $officialOption['user_id'] ?>"<?= $attendanceSelectedOfficial === $officialOption['user_id'] ? ' selected' : '' ?>><?= $esc($officialOption['name']) ?></option>
                        <?php endforeach; ?>
                    </select>
                </div>
            </form>
        </div>

        <div class="card">
            <div class="card-header d-flex flex-wrap justify-content-between align-items-center gap-2">
                <span><?= $attendanceSelectedOfficial !== null ? 'Official Attendance History' : 'Official Attendance' ?></span>
                <small class="text-muted fw-normal">Green: 6 hours or more &middot; Red: under 6 hours</small>
            </div>
            <div class="card-body pt-2">
                <div class="table-responsive">
                    <table class="table table-custom align-middle mb-0 attendance-table">
                        <thead>
                            <tr>
                                <th>Name</th>
                                <th>Position</th>
                                <th>Date</th>
                                <th>Time in</th>
                                <th>Time out</th>
                                <th class="text-end">Hours</th>
                            </tr>
                        </thead>
                        <tbody>
                        <?php if ($attendanceOfficials === []): ?>
                            <tr><td colspan="6" class="text-center text-muted py-4"><?= $attendanceSelectedOfficial !== null ? 'No attendance records found for this official.' : 'No officials logged in on this date.' ?></td></tr>
                        <?php else: ?>
                            <?php foreach ($attendanceOfficials as $official): ?>
                                <?php
                                $hasHours = $official['hours_label'] !== null;
                                $hoursClass = !$hasHours
                                    ? 'attendance-hours-none'
                                    : ((float) $official['hours'] >= 6 ? 'attendance-hours-good' : 'attendance-hours-low');
                                ?>
                                <tr>
                                    <td>
                                        <div class="d-flex align-items-center gap-2">
                                            <span class="official-avatar"><?= $esc($attendanceInitials($official['name'])) ?></span>
                                            <strong><?= $esc($official['name']) ?></strong>
                                        </div>
                                    </td>
                                    <td><?= $esc($official['position']) ?></td>
                                    <td class="text-muted"><?= $esc($official['work_date_label'] ?? $attendanceDateShort) ?></td>
                                    <td>
                                        <?php if ($official['time_in'] !== null): ?>
                                            <span class="status-pill status-released"><?= $esc($official['time_in']) ?></span>
                                        <?php else: ?>
                                            <span class="text-muted">&mdash;</span>
                                        <?php endif; ?>
                                    </td>
                                    <td>
                                        <?php if ($official['time_out'] !== null): ?>
                                            <span class="status-pill status-pending"><?= $esc($official['time_out']) ?></span>
                                        <?php else: ?>
                                            <span class="text-muted">&mdash;</span>
                                        <?php endif; ?>
                                    </td>
                                    <td class="text-end">
                                        <?php if ($hasHours): ?>
                                            <span class="attendance-hours-badge <?= $hoursClass ?>"><?= $esc($official['hours_label']) ?></span>
                                        <?php else: ?>
                                            <span class="attendance-hours-badge attendance-hours-none">No record</span>
                                        <?php endif; ?>
                                    </td>
                                </tr>
                            <?php endforeach; ?>
                        <?php endif; ?>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js" integrity="sha384-geWF76RCwLtnZ8qwWowPQNguL3RmwHVBC9FhGdlKrxdiJJigb/j/68SIy3Te4Bkz" crossorigin="anonymous"></script>
<script>window.EB_BASE = <?= json_encode(url('')) ?>;</script>
<script src="<?= url('assets/admin/js/main.js') ?>"></script>
</body>
</html>
