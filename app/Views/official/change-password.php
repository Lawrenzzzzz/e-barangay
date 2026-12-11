<?php
declare(strict_types=1);
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="csrf-token" content="<?= $esc($csrf) ?>">
  <title>Change Password - E-Barangay Official</title>
  <link rel="icon" type="image/png" href="<?= url('assets/auth/eb-logo-icon.png') ?>">
  <link rel="apple-touch-icon" href="<?= url('assets/auth/eb-logo-icon.png') ?>">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">

  
  <link rel="stylesheet" href="<?= url('assets/official/libs/bootstrap/css/bootstrap.min.css') ?>">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
  
  <link rel="stylesheet" href="<?= url('assets/official/css/ebarangay.css') ?>">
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
      <?php if (can((int) current_user_id(), PERMISSION_MANAGE_PROJECTS)): ?>
      <a class="nav-link" href="<?= url('official/projects') ?>">
        <i class="bi bi-kanban"></i><span>Projects</span>
      </a>
      <?php endif; ?>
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
      
      <!-- SETTINGS WITH SUB-OPTIONS -->
      <div class="settings-parent">
        <a class="nav-link" href="<?= url('official/document-fees') ?>">
          <i class="bi bi-gear"></i><span>Settings</span>
        </a>
        <button class="settings-caret-btn" type="button" data-bs-toggle="collapse" data-bs-target="#officialSettingsSubmenu" aria-expanded="true" aria-controls="officialSettingsSubmenu" aria-label="Toggle settings options">
          <i class="bi bi-chevron-down"></i>
        </button>
      </div>

      <div class="collapse show" id="officialSettingsSubmenu">
        <div class="settings-submenu">
          <a class="nav-link" href="<?= url('official/document-fees') ?>">
            <i class="bi bi-receipt"></i><span>Documents Fees</span>
          </a>
          <a class="nav-link active" href="<?= url('official/change-password') ?>">
            <i class="bi bi-key"></i><span>Change Password</span>
          </a>

          <a class="nav-link" href="<?= url('official/settings') ?>#profile-information">
            <i class="bi bi-person-circle"></i><span>Profile Information</span>
          </a>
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
          <h5>Change Password</h5>
          <small>Municipality of Nasugbu - Barangay Bucana</small>
        </div>
      </div>
    </div>

    <div class="eb-content">
      <div class="mb-4" style="max-width: 720px;">
        <p class="text-muted mb-0" style="font-size: .85rem;">
          Keep your account secure by updating the password you use to sign in to your official account.
        </p>
      </div>

      <form id="change-password-form" novalidate>
        <div class="row g-4 justify-content-center">

          <!-- CHANGE PASSWORD -->
          <div class="col-lg-6" id="change-password">
            <div class="settings-card">
              <h6>Change Password</h6>
              <p class="subtitle">Update the password used to sign in to your official account.</p>

              <div class="alert py-2 d-none" id="change-password-alert" role="alert"></div>

              <div class="mb-3">
                <label class="form-label" for="current-password">Current Password</label>
                <input type="password" class="form-control" id="current-password" name="current_password" placeholder="Enter current password" autocomplete="current-password">
              </div>

              <div class="mb-3">
                <label class="form-label" for="new-password">New Password</label>
                <input type="password" class="form-control" id="new-password" name="new_password" placeholder="Enter new password" autocomplete="new-password">
              </div>

              <div class="mb-0">
                <label class="form-label" for="confirm-password">Confirm New Password</label>
                <input type="password" class="form-control" id="confirm-password" name="confirm_password" placeholder="Re-enter new password" autocomplete="new-password">
              </div>
            </div>
          </div>

        </div>

        <!-- SAVE BAR -->
        <div class="save-bar">
          <span class="text-muted" style="font-size: .82rem;">
            <i class="bi bi-info-circle me-1"></i> Make changes and click Save.
          </span>
          <div class="d-flex gap-2">
            <button class="btn btn-light border" type="reset">
              <i class="bi bi-arrow-counterclockwise me-1"></i> Reset
            </button>
            <button class="btn btn-success fw-semibold" type="submit">
              <i class="bi bi-check-lg me-1"></i> Save Changes
            </button>
          </div>
        </div>
      </form>
    </div>
  </div>

  <!-- Bootstrap JS -->
  <script src="<?= url('assets/official/libs/bootstrap/js/bootstrap.bundle.min.js') ?>"></script>
  <script>window.EB_BASE = <?= json_encode(url('')) ?>;</script>
  <script src="<?= url('assets/official/js/app.js') ?>"></script>
  <script src="<?= url('assets/official/js/change-password.js') ?>"></script>
</body>
</html>
