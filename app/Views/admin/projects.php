<?php
declare(strict_types=1);
$projects = list_projects();
$currentYear = (int) date('Y');
$sectorAllocations = project_sector_allocations($currentYear);
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="csrf-token" content="<?= eb_csrf_token() ?>">
    <title>Projects - <?= $esc($settingsBarangayName) ?></title>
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
            <li class="nav-item"><a class="nav-link active" href="<?= url('admin/projects') ?>"><i class="bi bi-kanban"></i> Projects</a></li>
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

    <!-- MAIN CONTENT -->
    <div id="content">
        <div class="page-header dashboard-hero">
            <div class="page-header-title d-flex align-items-center gap-3">
                <button class="btn btn-glass-icon d-lg-none" id="adminSidebarToggle" type="button" aria-label="Toggle menu">
                    <i class="bi bi-list"></i>
                </button>
                <div>
                    <span class="eyebrow">Barangay Administration</span>
                    <h3 class="fw-bold mb-1">Projects</h3>
                    <p class="dashboard-subtitle mb-0">Barangay infrastructure and community projects</p>
                </div>
            </div>
            <div class="dashboard-hero-meta">
                <button class="btn btn-primary-green fw-semibold d-inline-flex align-items-center gap-2" type="button" data-bs-toggle="modal" data-bs-target="#createProjectModal"><i class="bi bi-plus-lg"></i><span>Create Project</span></button>
            </div>
        </div>

        <div class="projects-search-top mb-3">
            <div class="search-field">
                <i class="bi bi-search search-field-icon" aria-hidden="true"></i>
                <input type="search" class="form-control search-field-input" id="project-search" placeholder="Search projects..." aria-label="Search projects">
                <button type="button" class="search-field-clear" id="project-search-clear" aria-label="Clear search" hidden>
                    <i class="bi bi-x-lg"></i>
                </button>
            </div>
        </div>

        <div class="row g-3 mb-4" id="project-grid"></div>

        <p class="text-muted small d-none" id="project-empty">No projects match your search.</p>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js" integrity="sha384-geWF76RCwLtnZ8qwWowPQNguL3RmwHVBC9FhGdlKrxdiJJigb/j/68SIy3Te4Bkz" crossorigin="anonymous"></script>
<script>window.EB_BASE = <?= json_encode(url('')) ?>;</script>
<script src="<?= url('assets/admin/js/main.js') ?>"></script>
<?php require dirname(__DIR__) . '/shared/project-manager.php'; ?>
</body>
</html>
