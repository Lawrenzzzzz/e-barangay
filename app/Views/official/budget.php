<?php
declare(strict_types=1);
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="csrf-token" content="<?= $esc($csrf) ?>">
  <title>Budget - E-Barangay Official</title>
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
    body.official-glass-page .btn-primary-green:hover, body.official-glass-page .btn-primary-green:focus { background-color: #16382a; border-color: #16382a; color: #fff; }
    body.official-glass-page .budget-actions-fab { width: 46px; height: 46px; padding: 0; border-radius: 50%; display: inline-flex; align-items: center; justify-content: center; box-shadow: 0 8px 18px rgba(31,77,58,.22); }
    body.official-glass-page .kpi-card .card-body { position: relative; padding: 1rem 1rem 1.1rem; }
    body.official-glass-page .kpi-icon { width: 42px; height: 42px; border-radius: 12px; display: inline-flex; align-items: center; justify-content: center; margin-bottom: .9rem; font-size: 1.15rem; color: #1f4d3a; background: linear-gradient(135deg, rgba(31,77,58,.18), rgba(31,77,58,.05)); border: 1px solid rgba(31,77,58,.1); }
    body.official-glass-page .kpi-title { font-size: .78rem; text-transform: uppercase; letter-spacing: .08em; color: var(--eb-text-muted); font-weight: 700; margin-bottom: .25rem; }
    body.official-glass-page .kpi-value { font-size: 1.55rem; font-weight: 800; color: #214436; margin-bottom: .1rem; line-height: 1.2; }
    body.official-glass-page .kpi-sub { font-size: .82rem; color: var(--eb-text-muted); margin: 0; }
    body.official-glass-page .budget-actions-icon { width: 44px; height: 44px; border-radius: 12px; flex: 0 0 44px; display: inline-flex; align-items: center; justify-content: center; font-size: 1.15rem; color: #1f4d3a; background: linear-gradient(135deg, rgba(31,77,58,.18), rgba(31,77,58,.06)); border: 1px solid rgba(31,77,58,.12); }
    body.official-glass-page .budget-action-group .form-label { color: #355246; font-size: .85rem; letter-spacing: .02em; }
    body.official-glass-page .budget-action-group .form-select { padding: .7rem 1rem; border-radius: 12px; font-weight: 500; }
    body.official-glass-page .budget-actions-divider { margin: 1.25rem 0; border-color: rgba(31,77,58,.12); opacity: 1; }
    body.official-glass-page .budget-action-btn { display: inline-flex; align-items: center; justify-content: center; gap: .6rem; padding: .75rem 1rem; border-radius: 12px; font-weight: 600; }
    @media (max-width: 767.98px) { body.official-glass-page .admin-stats-scroll { display: flex; flex-wrap: nowrap; overflow-x: auto; gap: .75rem; padding-bottom: .35rem; margin-bottom: 1.25rem !important; scroll-snap-type: x proximity; -webkit-overflow-scrolling: touch; } body.official-glass-page .admin-stats-scroll > [class*="col-"] { flex: 0 0 min(260px, 82vw); width: min(260px, 82vw); max-width: none; scroll-snap-align: start; } body.official-glass-page .kpi-value { font-size: 1.35rem; } }
  </style>
</head>
<body class="official-glass-page">
  <div class="eb-sidebar" id="ebSidebar">
    <div class="brand"><div class="brand-logo">M</div><div class="brand-text">E-Barangay<small>Municipal Admin</small></div></div>
    <div class="nav flex-column py-2 flex-grow-1">
            <a class="nav-link" href="<?= url('official/dashboard') ?>"><i class="bi bi-speedometer2"></i><span>Dashboard</span></a>
      <?php if (can((int) current_user_id(), PERMISSION_MANAGE_PROJECTS)): ?>
        <a class="nav-link" href="<?= url('official/projects') ?>"><i class="bi bi-kanban"></i><span>Projects</span></a>
      <?php endif; ?>
      <a class="nav-link active" href="<?= url('official/budget') ?>"><i class="bi bi-wallet2"></i><span>Budget</span></a>
      <a class="nav-link" href="<?= url('official/residents') ?>"><i class="bi bi-people"></i><span>Residents</span></a>
      <a class="nav-link" href="<?= url('official/document-requests') ?>"><i class="bi bi-file-earmark-text"></i><span>Document Requests</span></a>
      <a class="nav-link" href="<?= url('official/blotter') ?>"><i class="bi bi-journal-text"></i><span>Blotter</span></a>
      <a class="nav-link" href="<?= url('official/announcements') ?>"><i class="bi bi-megaphone"></i><span>Announcements</span></a>
      <a class="nav-link" href="<?= url('official/payments') ?>"><i class="bi bi-cash-coin"></i><span>Payments</span></a>
      <a class="nav-link" href="<?= url('official/reports') ?>"><i class="bi bi-bar-chart-line"></i><span>Reports</span></a>
      <div class="settings-parent">
        <a class="nav-link" href="<?= url('official/document-fees') ?>"><i class="bi bi-gear"></i><span>Settings</span></a>
        <button class="settings-caret-btn collapsed" type="button" data-bs-toggle="collapse" data-bs-target="#officialSettingsSubmenu" aria-expanded="false" aria-controls="officialSettingsSubmenu" aria-label="Toggle settings options"><i class="bi bi-chevron-down"></i></button>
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
      <div><div class="name"><?= $esc($officialFullName) ?></div><div class="role"><?= $esc($officialRoleName) ?></div></div>
    </div>
    <div class="px-3 pb-3"><button class="btn btn-outline-danger btn-sm w-100" id="official-signout" type="button"><i class="bi bi-box-arrow-right me-1"></i> Sign out</button></div>
  </div>

  <div class="eb-main">
    <div class="eb-topbar">
      <div class="d-flex align-items-center gap-3">
        <button class="btn btn-light d-lg-none" id="ebSidebarToggle" type="button" aria-label="Toggle menu"><i class="bi bi-list"></i></button>
        <div class="page-title"><h5>Budget</h5><small>Sector allocations and disbursements - FY <?= $currentYear ?></small></div>
      </div>
      <button class="btn btn-primary-green budget-actions-fab" type="button" data-bs-target="#budgetActionsModal" data-bs-toggle="modal" aria-label="Budget actions"><i class="bi bi-plus-lg"></i></button>
    </div>

    <div class="eb-content">
      <?php require __DIR__ . '/../shared/budget-manager.php'; ?>
    </div>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.7/dist/chart.umd.min.js" integrity="sha384-vsrfeLOOY6KuIYKDlmVH5UiBmgIdB1oEf7p01YgWHuqmOHfZr374+odEv96n9tNC" crossorigin="anonymous"></script>
  <script src="<?= url('assets/admin/js/charts.js') ?>"></script>
  <script src="<?= url('assets/official/libs/bootstrap/js/bootstrap.bundle.min.js') ?>"></script>
  <script>window.EB_BASE = <?= json_encode(url('')) ?>;</script>
  <script src="<?= url('assets/official/js/app.js') ?>"></script>
</body>
</html>
