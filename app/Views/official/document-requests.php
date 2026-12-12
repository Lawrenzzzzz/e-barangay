<?php
declare(strict_types=1);
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Document Requests - E-Barangay Official</title>
  <link rel="icon" type="image/png" href="<?= url('assets/auth/eb-logo-icon.png') ?>">
  <link rel="apple-touch-icon" href="<?= url('assets/auth/eb-logo-icon.png') ?>">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">

  
  <link rel="stylesheet" href="<?= url('assets/official/libs/bootstrap/css/bootstrap.min.css') ?>">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
  
  <link rel="stylesheet" href="<?= url('assets/official/css/ebarangay.css?v=2') ?>">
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
      
      <!-- ACTIVE HIGHLIGHT I2 SA DOCUMENT REQUESTS -->
      <a class="nav-link active" href="<?= url('official/document-requests') ?>">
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
          <h5>Document Requests</h5>
          <small>Municipality of Nasugbu - Barangay Bucana</small>
        </div>
      </div>
    </div>

    <div class="eb-content">
      <?php if ($documentRequestNotice !== ''): ?>
        <div class="alert alert-success py-2" role="alert"><?= $esc($documentRequestNotice) ?></div>
      <?php endif; ?>
      <?php if ($documentRequestError !== ''): ?>
        <div class="alert alert-danger py-2" role="alert"><?= $esc($documentRequestError) ?></div>
      <?php endif; ?>

      <div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4">
        <form class="search-box" method="get" action="<?= url('official/document-requests') ?>" role="search">
          <i class="bi bi-search"></i>
          <input type="hidden" name="status" value="<?= $esc($documentRequestTab) ?>">
          <input type="search" name="q" value="<?= $esc($documentRequestSearch) ?>" placeholder="Search reference, resident, or document..." aria-label="Search document requests">
        </form>
        <span class="text-muted small">
          <?= $documentRequestStats['pending'] ?> pending · <?= $documentRequestStats['processing'] ?> processing · <?= $documentRequestStats['ready'] ?> ready · <?= $documentRequestStats['rejected'] ?> cancelled
        </span>
      </div>

      <!-- TABS -->
      <div class="eb-tabs mb-4">
        <?php foreach ($documentRequestTabs as $tabKey => $tab): ?>
          <a class="eb-tab<?= $documentRequestTab === $tabKey ? ' active' : '' ?>"
             href="<?= $esc($documentRequestTabUrl($tabKey)) ?>"
             <?= $documentRequestTab === $tabKey ? 'aria-current="page"' : '' ?>>
            <?= $esc($tab['label']) ?> <span class="opacity-75">(<?= (int) $tab['count'] ?>)</span>
          </a>
        <?php endforeach; ?>
      </div>

      <div id="documentRequestResults">
        <?php require __DIR__ . '/partials/document-requests-results.php'; ?>
      </div>
    </div>
  </div>

  <?php if ($documentRequestArchived): ?>
    <a href="<?= url('official/document-requests') ?>" class="btn btn-primary archive-fab"><i class="bi bi-arrow-left"></i> Back to requests</a>
  <?php else: ?>
    <a href="<?= url('official/document-requests') ?>?status=archived" class="btn btn-primary archive-fab"><i class="bi bi-archive"></i> Archive (<?= (int) $documentRequestStats['archived'] ?>)</a>
  <?php endif; ?>

  <!-- Bootstrap JS -->
  <script src="<?= url('assets/official/libs/bootstrap/js/bootstrap.bundle.min.js') ?>"></script>
  <script>window.EB_BASE = <?= json_encode(url('')) ?>;</script>
  <script src="<?= url('assets/official/js/app.js') ?>"></script>
  <script>
  (function () {
    var results = document.getElementById('documentRequestResults');
    var searchForm = document.querySelector('.search-box');
    var searchInput = searchForm ? searchForm.querySelector('input[name="q"]') : null;
    if (!results || !searchForm || !searchInput) return;

    var status = <?= json_encode($documentRequestTab) ?>;
    var endpoint = <?= json_encode(url('api/official-document-requests')) ?>;
    var debounceTimer = null;
    var requestController = null;

    function syncReference(dialog) {
      var method = dialog.querySelector('[name="payment_method"]');
      var reference = dialog.querySelector('[name="reference_no"]');
      if (!method || !reference) return;

      if (method.value === 'cash') {
        reference.readOnly = true;
        reference.value = reference.dataset.cashReference || '';
      } else {
        reference.readOnly = false;
        reference.value = '';
        reference.focus();
      }
    }

    function initClaimDialogs() {
      results.querySelectorAll('.claim-dialog').forEach(function (dialog) {
        var method = dialog.querySelector('[name="payment_method"]');
        var form = dialog.querySelector('form');
        var reference = dialog.querySelector('[name="reference_no"]');

        if (method) {
          method.addEventListener('change', function () { syncReference(dialog); });
        }

        dialog.querySelectorAll('[data-claim-close]').forEach(function (button) {
          button.addEventListener('click', function () { dialog.close(); });
        });

        if (form) {
          form.addEventListener('submit', function (event) {
            if (method && method.value === 'online' && (!reference || reference.value.trim().length < 3)) {
              event.preventDefault();
              if (reference) reference.focus();
              return;
            }
            var submit = form.querySelector('button[type="submit"]');
            if (submit) {
              submit.disabled = true;
              submit.textContent = 'Saving…';
            }
          });
        }
      });

      results.querySelectorAll('[data-claim-open]').forEach(function (trigger) {
        trigger.addEventListener('click', function () {
          var dialog = document.getElementById(trigger.dataset.claimOpen);
          if (!dialog) return;
          var method = dialog.querySelector('[name="payment_method"]');
          if (method) method.value = 'cash';
          syncReference(dialog);
          dialog.showModal();
        });
      });
    }

    function syncAddressBar(value) {
      var url = new URL(window.location.href);
      if (value !== '') {
        url.searchParams.set('q', value);
      } else {
        url.searchParams.delete('q');
      }
      url.searchParams.set('status', status);

      try {
        window.history.replaceState({}, '', url.toString());
      } catch (error) {
        /* ignore history errors */
      }

      document.querySelectorAll('.eb-tab').forEach(function (link) {
        var tabUrl = new URL(link.href, window.location.origin);
        if (value !== '') {
          tabUrl.searchParams.set('q', value);
        } else {
          tabUrl.searchParams.delete('q');
        }
        link.href = tabUrl.toString();
      });
    }

    function runSearch(value) {
      if (requestController) {
        requestController.abort();
      }
      requestController = new AbortController();

      var url = new URL(endpoint, window.location.origin);
      url.searchParams.set('status', status);
      if (value !== '') {
        url.searchParams.set('q', value);
      }

      fetch(url.toString(), {
        headers: { Accept: 'application/json' },
        credentials: 'same-origin',
        signal: requestController.signal
      })
        .then(function (response) {
          return response.json().then(function (data) {
            if (!response.ok || !data.ok) {
              throw new Error(data && data.error ? data.error : 'Unable to search document requests.');
            }
            return data;
          });
        })
        .then(function (data) {
          results.innerHTML = data.html || '';
          initClaimDialogs();
          syncAddressBar(value);
        })
        .catch(function (error) {
          if (error && error.name === 'AbortError') return;
          console.error(error);
        });
    }

    searchForm.addEventListener('submit', function (event) {
      event.preventDefault();
      clearTimeout(debounceTimer);
      runSearch(searchInput.value.trim());
    });

    searchInput.addEventListener('input', function () {
      clearTimeout(debounceTimer);
      var value = searchInput.value.trim();
      debounceTimer = setTimeout(function () { runSearch(value); }, 250);
    });

    initClaimDialogs();
  })();
  </script>
</body>
</html>
