<?php
declare(strict_types=1);

$statusClass = static function (string $status): string {
    return match (strtolower($status)) {
        'active' => 'status-completed',
        'pending' => 'status-pending',
        default => 'status-pill-neutral',
    };
};
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="csrf-token" content="<?= $esc(eb_csrf_token()) ?>">
    <title>Official Accounts - <?= $esc($settingsBarangayName) ?></title>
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
            <li class="nav-item"><a class="nav-link" href="<?= url('admin/budget') ?>"><i class="bi bi-wallet2"></i> Budget</a></li>
            <li class="nav-item"><a class="nav-link" href="<?= url('admin/projects') ?>"><i class="bi bi-kanban"></i> Projects</a></li>
            <li class="nav-item"><a class="nav-link" href="<?= url('admin/residents') ?>"><i class="bi bi-people"></i> Residents</a></li>
            <li class="nav-item"><a class="nav-link" href="<?= url('admin/reports') ?>"><i class="bi bi-file-earmark-text"></i> Reports</a></li>
            <li class="nav-item"><a class="nav-link" href="<?= url('admin/attendance') ?>"><i class="bi bi-calendar-check"></i> Attendance</a></li>
            <li class="nav-item">
                <div class="settings-parent active">
                    <a class="nav-link" href="<?= url('admin/settings') ?>"><i class="bi bi-gear"></i><span>Settings</span></a>
                    <button class="settings-caret-btn" type="button" data-bs-toggle="collapse" data-bs-target="#settings-submenu" aria-expanded="true" aria-controls="settings-submenu" aria-label="Toggle settings options"><i class="bi bi-chevron-down"></i></button>
                </div>
                <div class="collapse show" id="settings-submenu">
                    <ul class="nav flex-column settings-submenu">
                        <li class="nav-item"><a class="nav-link" href="<?= url('admin/settings') ?>"><i class="bi bi-building"></i><span>Barangay Profile</span></a></li>
                        <li class="nav-item"><a class="nav-link" href="<?= url('admin/add-official-account') ?>"><i class="bi bi-person-plus"></i><span>Add Official Account</span></a></li>
                        <li class="nav-item"><a class="nav-link active" href="<?= url('admin/official-accounts') ?>"><i class="bi bi-people"></i><span>Official Accounts</span></a></li>
                        <li class="nav-item"><a class="nav-link" href="<?= url('admin/change-password') ?>"><i class="bi bi-key"></i><span>Change Password</span></a></li>
                    </ul>
                </div>
            </li>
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

    <main id="content">
        <div class="page-header dashboard-hero">
            <div class="d-flex align-items-center gap-3">
                <button class="btn btn-glass-icon d-lg-none" id="adminSidebarToggle" type="button" aria-label="Toggle menu"><i class="bi bi-list"></i></button>
                <div>
                    <span class="eyebrow">Barangay Administration</span>
                    <h3 class="fw-bold mb-1">Official Accounts</h3>
                    <p class="dashboard-subtitle mb-0">View the accounts created for barangay officials</p>
                </div>
            </div>
        </div>

        <section class="card">
            <div class="card-header d-flex flex-wrap align-items-center justify-content-between gap-3">
                <div>
                    <h5 class="mb-1">All Official Accounts</h5>
                    <small class="text-muted"><span id="official-account-count"><?= count($officialAccounts) ?></span> accounts</small>
                </div>
                <div class="search-field page-header-search m-0">
                    <i class="bi bi-search search-field-icon"></i>
                    <input class="search-field-input" id="official-account-search" type="search" placeholder="Search officials" aria-label="Search official accounts">
                </div>
            </div>
            <div class="card-body pt-3">
                <div class="table-responsive">
                    <table class="table table-custom align-middle mb-0" id="official-accounts-table">
                        <thead><tr><th>Official</th><th>Position</th><th>Employee No.</th><th>Contact</th><th>Status</th><th>Actions</th></tr></thead>
                        <tbody>
                        <?php foreach ($officialAccounts as $official): ?>
                            <?php $searchText = strtolower(implode(' ', [$official['full_name'], $official['email'], $official['phone'], $official['position'], $official['employee_number'], $official['status']])); ?>
                            <tr data-account-row data-search="<?= $esc($searchText) ?>" data-account-name="<?= $esc($official['full_name']) ?>">
                                <td><strong><?= $esc($official['full_name']) ?></strong><small class="d-block text-muted"><?= $esc($official['email']) ?></small></td>
                                <td><?= $esc($official['position']) ?></td>
                                <td><?= $official['employee_number'] !== '' ? $esc($official['employee_number']) : '&mdash;' ?></td>
                                <td><?= $official['phone'] !== '' ? $esc($official['phone']) : '&mdash;' ?></td>
                                <td><span class="status-pill <?= $esc($statusClass($official['status'])) ?>"><?= $esc(ucfirst($official['status'])) ?></span></td>
                                <td><button class="btn btn-outline-danger btn-sm" type="button" data-delete-official="<?= (int) $official['id'] ?>"><i class="bi bi-trash me-1" aria-hidden="true"></i>Delete</button></td>
                            </tr>
                        <?php endforeach; ?>
                        </tbody>
                    </table>
                </div>
                <div class="text-center py-5 <?= $officialAccounts === [] ? '' : 'd-none' ?>" id="official-accounts-empty">
                    <i class="bi bi-person-lines-fill fs-2 text-muted"></i>
                    <p class="fw-semibold mt-2 mb-0">No official accounts have been created yet.</p>
                </div>
                <p class="text-center text-muted py-4 mb-0 d-none" id="official-accounts-no-results">No accounts match your search.</p>
            </div>
        </section>
    </main>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js" integrity="sha384-geWF76RCwLtnZ8qwWowPQNguL3RmwHVBC9FhGdlKrxdiJJigb/j/68SIy3Te4Bkz" crossorigin="anonymous"></script>
<script>window.EB_BASE = <?= json_encode(url('')) ?>;</script>
<script src="<?= url('assets/admin/js/main.js') ?>"></script>
<script>
document.addEventListener('DOMContentLoaded', () => {
    const input = document.getElementById('official-account-search');
    const count = document.getElementById('official-account-count');
    const empty = document.getElementById('official-accounts-empty');
    const noResults = document.getElementById('official-accounts-no-results');
    const csrf = document.querySelector('meta[name="csrf-token"]').content;
    const refreshEmptyState = () => {
        const rows = Array.from(document.querySelectorAll('[data-account-row]'));
        const visible = rows.filter((row) => !row.classList.contains('d-none')).length;
        count.textContent = String(visible);
        empty.classList.toggle('d-none', rows.length !== 0);
        noResults.classList.toggle('d-none', visible !== 0 || rows.length === 0);
    };

    input.addEventListener('input', () => {
        const query = input.value.trim().toLowerCase();
        document.querySelectorAll('[data-account-row]').forEach((row) => {
            const matches = row.dataset.search.includes(query);
            row.classList.toggle('d-none', !matches);
        });
        refreshEmptyState();
    });

    document.querySelectorAll('[data-delete-official]').forEach((button) => {
        button.addEventListener('click', async () => {
            const row = button.closest('[data-account-row]');
            const officialName = row.dataset.accountName;
            if (!window.confirm(`Delete the official account for ${officialName}?`)) {
                return;
            }

            button.disabled = true;
            try {
                const apiBase = String(window.EB_BASE || '').replace(/\/+$/, '');
                const response = await fetch(`${apiBase}/api/settings`, {
                    method: 'POST',
                    headers: {
                        Accept: 'application/json',
                        'Content-Type': 'application/json',
                        'X-CSRF-Token': csrf,
                    },
                    credentials: 'same-origin',
                    body: JSON.stringify({ action: 'delete_official', user_id: Number(button.dataset.deleteOfficial) }),
                });
                const responseText = await response.text();
                let data;
                try {
                    data = JSON.parse(responseText);
                } catch (parseError) {
                    throw new Error(`The server returned an invalid response (HTTP ${response.status}). Refresh and try again.`);
                }
                if (!response.ok || data.ok !== true) {
                    throw new Error(data.error || 'Unable to delete this account.');
                }

                row.remove();
                refreshEmptyState();
            } catch (error) {
                window.alert(error.message || 'Unable to delete this account. Please try again.');
                button.disabled = false;
            }
        });
    });
});
</script>
</body>
</html>
