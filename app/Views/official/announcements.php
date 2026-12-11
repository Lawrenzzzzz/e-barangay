<?php
declare(strict_types=1);

$currentOfficialId = (int) current_user_id();
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="csrf-token" content="<?= $esc($csrf) ?>">
  <title>Announcements - E-Barangay Official</title>
  <link rel="icon" type="image/png" href="<?= url('assets/auth/eb-logo-icon.png') ?>">
  <link rel="apple-touch-icon" href="<?= url('assets/auth/eb-logo-icon.png') ?>">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">

  
  <link rel="stylesheet" href="<?= url('assets/official/libs/bootstrap/css/bootstrap.min.css') ?>">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
  
  <link rel="stylesheet" href="<?= url('assets/official/css/ebarangay.css') ?>">
  <style>
    /* Announcements layout */
    #list { padding-right: .35rem; }
    .announcement-card:last-child { margin-bottom: 0; }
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
      
      <!-- ACTIVE HIGHLIGHT I2 SA ANNOUNCEMENTS -->
      <a class="nav-link active" href="<?= url('official/announcements') ?>">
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
          <h5>Announcements</h5>
          <small>Municipality of Nasugbu - Barangay Bucana</small>
        </div>
      </div>
    </div>

    <div class="eb-content">
      <!-- HEADER ROW -->
      <div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4">
        <span class="text-muted fw-semibold" id="announcement-count" style="font-size: .85rem;">
          Showing <?= count($announcements) ?> <?= count($announcements) === 1 ? 'announcement' : 'announcements' ?>
        </span>
        <button class="btn btn-success fw-semibold" type="button" data-bs-target="#newAnnouncementModal">
          <i class="bi bi-plus-lg me-1"></i> New Announcement
        </button>
      </div>

      <!-- ANNOUNCEMENTS LIST -->
      <div id="list" class="table-scrollable pr-2">
        <?php if ($announcements): ?>
          <?php foreach ($announcements as $announcement): ?>
            <article class="announcement-card" data-announcement-card style="border-left-color: <?= $esc($announcement['accent_color']) ?>;">
              <div class="d-flex justify-content-between align-items-start mb-2 gap-3">
                <div>
                  <span class="badge <?= $esc($announcement['badge_class']) ?>"><?= $esc($announcement['type_label']) ?></span>
                  <h6 class="mt-2 mb-1 fw-bold"><?= $esc($announcement['title']) ?></h6>
                </div>
                <div class="d-flex flex-column align-items-end gap-2">
                  <small class="text-muted text-nowrap">Posted <?= $esc(date('M j, Y', strtotime($announcement['created_at']))) ?></small>
                  <?php if ((int) $announcement['created_by'] === $currentOfficialId): ?>
                    <button class="btn btn-outline-danger btn-sm" type="button" data-delete-announcement="<?= (int) $announcement['id'] ?>" data-announcement-title="<?= $esc($announcement['title']) ?>">
                      <i class="bi bi-trash me-1" aria-hidden="true"></i>Delete
                    </button>
                  <?php endif; ?>
                </div>
              </div>
              <p class="mb-0 text-muted"><?= nl2br($esc($announcement['content'])) ?></p>
            </article>
          <?php endforeach; ?>
        <?php else: ?>
          <p class="text-center text-muted py-4 mb-0" id="announcements-empty-state">No announcements posted yet.</p>
        <?php endif; ?>
      </div>
    </div>
  </div>

  <div class="modal fade" id="newAnnouncementModal" tabindex="-1" aria-labelledby="newAnnouncementModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content">
        <form id="new-announcement-form" novalidate>
          <div class="modal-header align-items-start">
            <div>
              <h5 class="modal-title" id="newAnnouncementModalLabel">New announcement</h5>
              <div class="small text-muted mt-1">Choose a type, then add a title and content.</div>
            </div>
            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
          </div>
          <div class="modal-body">
            <div class="alert alert-danger py-2 d-none" id="new-announcement-error" role="alert"></div>
            <div class="mb-3">
              <label class="form-label" for="na-type">Type</label>
              <select class="form-select" id="na-type" name="type" required>
                <option value="">Select a type</option>
                <option value="Health">Health</option>
                <option value="Education">Education</option>
                <option value="Infrastructure">Infrastructure</option>
                <option value="Safety">Safety</option>
                <option value="Notice">Notice</option>
              </select>
            </div>
            <div class="mb-3">
              <label class="form-label" for="na-title">Title of the announcement</label>
              <input class="form-control" id="na-title" name="title" maxlength="120" placeholder="Enter the announcement title" required>
            </div>
            <div>
              <label class="form-label" for="na-content">Content</label>
              <textarea class="form-control" id="na-content" name="content" rows="5" maxlength="2000" placeholder="Write the announcement details" required></textarea>
            </div>
          </div>
          <div class="modal-footer">
            <button type="button" class="btn btn-light border" data-bs-dismiss="modal">Cancel</button>
            <button type="submit" class="btn btn-success fw-semibold">
              <i class="bi bi-megaphone me-1"></i> Post announcement
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>

  <!-- Bootstrap JS -->
  <script src="<?= url('assets/official/libs/bootstrap/js/bootstrap.bundle.min.js') ?>"></script>
  <script>window.EB_BASE = <?= json_encode(url('')) ?>;</script>
  <script src="<?= url('assets/official/js/app.js') ?>"></script>
  <script>
    document.addEventListener('DOMContentLoaded', () => {
      const csrf = document.querySelector('meta[name="csrf-token"]').content;
      const list = document.getElementById('list');
      const count = document.getElementById('announcement-count');

      document.querySelectorAll('[data-delete-announcement]').forEach((button) => {
        button.addEventListener('click', async () => {
          const announcementTitle = button.dataset.announcementTitle;
          if (!window.confirm(`Delete the announcement “${announcementTitle}”?`)) {
            return;
          }

          button.disabled = true;
          try {
            const apiBase = String(window.EB_BASE || '').replace(/\/+$/, '');
            const response = await fetch(`${apiBase}/api/announcements`, {
              method: 'POST',
              headers: {
                Accept: 'application/json',
                'Content-Type': 'application/json',
                'X-CSRF-Token': csrf,
              },
              credentials: 'same-origin',
              body: JSON.stringify({ action: 'delete', announcement_id: Number(button.dataset.deleteAnnouncement) }),
            });
            const data = await response.json();
            if (!response.ok || data.ok !== true) {
              throw new Error(data.error || 'Unable to delete this announcement.');
            }

            button.closest('[data-announcement-card]').remove();
            const remaining = list.querySelectorAll('[data-announcement-card]').length;
            count.textContent = `Showing ${remaining} ${remaining === 1 ? 'announcement' : 'announcements'}`;
            if (remaining === 0) {
              list.innerHTML = '<p class="text-center text-muted py-4 mb-0" id="announcements-empty-state">No announcements posted yet.</p>';
            }
          } catch (error) {
            window.alert(error.message || 'Unable to delete this announcement. Please try again.');
            button.disabled = false;
          }
        });
      });
    });
  </script>
</body>
</html>
