<?php
declare(strict_types=1);
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="csrf-token" content="<?= $esc($csrf) ?>">
  <title>Projects - E-Barangay Official</title>
  <link rel="icon" type="image/png" href="<?= url('assets/auth/eb-logo-icon.png') ?>">
  <link rel="apple-touch-icon" href="<?= url('assets/auth/eb-logo-icon.png') ?>">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="<?= url('assets/official/libs/bootstrap/css/bootstrap.min.css') ?>">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
  <link rel="stylesheet" href="<?= url('assets/official/css/ebarangay.css') ?>">
  <style>
    body.official-glass-page .btn-primary-green { background-color: #1f4d3a; border-color: #1f4d3a; color: #fff; }
    body.official-glass-page .btn-primary-green:hover,
    body.official-glass-page .btn-primary-green:focus { background-color: #16382a; border-color: #16382a; color: #fff; }
    body.official-glass-page .projects-search-top .search-field { max-width: 420px; }
    body.official-glass-page .search-field { position: relative; display: flex; align-items: center; background-color: var(--eb-surface-muted); border: 1px solid var(--eb-border); border-radius: 50px; }
    body.official-glass-page .search-field:focus-within { background-color: #fff; border-color: #1f4d3a; box-shadow: 0 0 0 .2rem rgba(31, 77, 58, .12); }
    body.official-glass-page .search-field-icon { position: absolute; left: 15px; color: var(--eb-text-muted); font-size: .9rem; pointer-events: none; }
    body.official-glass-page .search-field-input { width: 100%; padding: 9px 38px 9px 40px; border: 0; border-radius: 50px; background: transparent; box-shadow: none !important; font-size: .875rem; }
    body.official-glass-page .search-field-input:focus { background: transparent; }
    body.official-glass-page .search-field-input::-webkit-search-cancel-button { -webkit-appearance: none; appearance: none; }
    body.official-glass-page .search-field-clear { position: absolute; right: 8px; display: inline-flex; align-items: center; justify-content: center; width: 24px; height: 24px; padding: 0; border: 0; border-radius: 50%; background-color: #dfe6e2; color: var(--eb-text-muted); font-size: .6rem; line-height: 1; cursor: pointer; }
    body.official-glass-page .search-field-clear[hidden] { display: none; }
    body.official-glass-page .status-pill { padding: 4px 12px; border-radius: 50px; font-size: .75rem; font-weight: 700; display: inline-block; }
    body.official-glass-page .status-released { background-color: #d1e7dd; color: #0f5132; }
    body.official-glass-page .status-pending { background-color: #fff3cd; color: #664d03; }
    body.official-glass-page .status-completed { background-color: #cfe2ff; color: #084298; }
    body.official-glass-page .budget-actions-icon { width: 44px; height: 44px; border-radius: 12px; flex: 0 0 44px; display: inline-flex; align-items: center; justify-content: center; font-size: 1.15rem; color: #1f4d3a; background: linear-gradient(135deg, rgba(31,77,58,.18), rgba(31,77,58,.06)); border: 1px solid rgba(31,77,58,.12); }
    body.official-glass-page .sector-budget-card { background: rgba(248, 250, 252, .65); border: 1px solid rgba(31, 77, 58, .12); }
    body.official-glass-page .sector-budget-card .border-top { border-color: rgba(31, 77, 58, .12) !important; }
    body.official-glass-page .project-status-btn { border-radius: 10px; padding: .45rem 1rem; }
  </style>
</head>
<body class="official-glass-page">

  <div class="eb-sidebar" id="ebSidebar">
    <div class="brand">
      <div class="brand-logo">M</div>
      <div class="brand-text">
        E-Barangay
        <small>Municipal Admin</small>
      </div>
    </div>

    <div class="nav flex-column py-2 flex-grow-1">
            <a class="nav-link" href="<?= url('official/dashboard') ?>">
        <i class="bi bi-speedometer2"></i><span>Dashboard</span>
      </a>
      <a class="nav-link active" href="<?= url('official/projects') ?>">
        <i class="bi bi-kanban"></i><span>Projects</span>
      </a>
      <?php if (can((int) current_user_id(), PERMISSION_MANAGE_BUDGET)): ?>
      <a class="nav-link" href="<?= url('official/budget') ?>">
        <i class="bi bi-wallet2"></i><span>Budget</span>
      </a>
      <?php endif; ?>
      <a class="nav-link" href="<?= url('official/residents') ?>">
        <i class="bi bi-people"></i><span>Residents</span>
      </a>
      <a class="nav-link" href="<?= url('official/document-requests') ?>">
        <i class="bi bi-file-earmark-text"></i><span>Document Requests</span>
      </a>
      <a class="nav-link" href="<?= url('official/blotter') ?>">
        <i class="bi bi-journal-text"></i><span>Blotter</span>
      </a>
      <a class="nav-link" href="<?= url('official/announcements') ?>">
        <i class="bi bi-megaphone"></i><span>Announcements</span>
      </a>
      <a class="nav-link" href="<?= url('official/payments') ?>">
        <i class="bi bi-cash-coin"></i><span>Payments</span>
      </a>
      <a class="nav-link" href="<?= url('official/reports') ?>">
        <i class="bi bi-bar-chart-line"></i><span>Reports</span>
      </a>
      <div class="settings-parent">
        <a class="nav-link" href="<?= url('official/document-fees') ?>">
          <i class="bi bi-gear"></i><span>Settings</span>
        </a>
        <button class="settings-caret-btn collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#officialSettingsSubmenu" aria-expanded="false" aria-controls="officialSettingsSubmenu" aria-label="Toggle settings options">
          <i class="bi bi-chevron-down"></i>
        </button>
      </div>

      <div class="collapse" id="officialSettingsSubmenu">
        <div class="settings-submenu">
          <a class="nav-link" href="<?= url('official/document-fees') ?>"><i class="bi bi-receipt"></i><span>Documents Fees</span></a>
          <a class="nav-link" href="<?= url('official/change-password') ?>"><i class="bi bi-key"></i><span>Change Password</span></a>
          <a class="nav-link" href="<?= url('official/settings') ?>#profile-information"><i class="bi bi-person-circle"></i><span>Profile Information</span></a>
        </div>
      </div>
    </div>

    <div class="user-profile">
      <img src="<?= $esc($officialAvatarUrl) ?>" alt="<?= $esc($officialFullName) ?>" class="avatar">
      <div>
        <div class="name"><?= $esc($officialFullName) ?></div>
        <div class="role"><?= $esc($officialRoleName) ?></div>
      </div>
    </div>

    <div class="px-3 pb-3">
      <button class="btn btn-outline-danger btn-sm w-100" id="official-signout" type="button">
        <i class="bi bi-box-arrow-right me-1"></i> Sign out
      </button>
    </div>
  </div>

  <div class="eb-main">
    <div class="eb-topbar">
      <div class="d-flex align-items-center gap-3">
        <button class="btn btn-light d-lg-none" id="ebSidebarToggle" type="button" aria-label="Toggle menu">
          <i class="bi bi-list"></i>
        </button>
        <div class="page-title">
          <h5>Projects</h5>
          <small>Municipality of Nasugbu - Barangay Bucana</small>
        </div>
      </div>
    </div>

    <div class="eb-content">
      <div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4">
        <span class="text-muted fw-semibold" style="font-size: 1rem;">Barangay infrastructure and community projects</span>
        <button class="btn btn-primary-green fw-semibold d-inline-flex align-items-center gap-2" type="button" data-bs-toggle="modal" data-bs-target="#createProjectModal">
          <i class="bi bi-plus-lg"></i><span>Create Project</span>
        </button>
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

  <script src="<?= url('assets/official/libs/bootstrap/js/bootstrap.bundle.min.js') ?>"></script>
  <script>window.EB_BASE = <?= json_encode(url('')) ?>;</script>
  <script src="<?= url('assets/official/js/app.js') ?>"></script>
  <?php require dirname(__DIR__) . '/shared/project-manager.php'; ?>
</body>
</html>
