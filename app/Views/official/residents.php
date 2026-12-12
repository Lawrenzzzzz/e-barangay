<?php
declare(strict_types=1);

$residentSearch = $residentSearch ?? '';
$archivedResidents = $archivedResidents ?? (function_exists('list_archived_official_residents')
    ? list_archived_official_residents($residentSearch)
    : []);
$residentArchiveDays = $residentArchiveDays ?? (function_exists('resident_archive_retention_days')
    ? resident_archive_retention_days()
    : 30);

$residentSearchIndex = static function (array $resident): string {
    return mb_strtolower(implode(' ', array_filter([
        $resident['full_name'],
        $resident['resident_code'],
        $resident['email'],
        $resident['phone'],
        (string) ($resident['household_number'] ?? ''),
        $resident['address_line'],
    ], static fn ($value): bool => $value !== '')));
};

$householdGroups = [];
foreach ($residents as $resident) {
    $householdKey = trim((string) ($resident['household_number'] ?? ''));
    if ($householdKey === '') {
        continue;
    }
    if (!isset($householdGroups[$householdKey])) {
        $householdGroups[$householdKey] = ['members' => []];
    }
    $householdGroups[$householdKey]['members'][] = $resident;
}

foreach ($householdGroups as &$householdGroup) {
    $members = $householdGroup['members'];
    $parentIndex = null;
    foreach ($members as $index => $member) {
        if (($member['resident_type'] ?? null) === 'parent') {
            $parentIndex = $index;
            break;
        }
    }

    if ($parentIndex === null) {
        $parentIndex = 0;
        foreach ($members as $index => $member) {
            $memberTime = strtotime((string) ($member['created_at'] ?? '')) ?: PHP_INT_MAX;
            $parentTime = strtotime((string) ($members[$parentIndex]['created_at'] ?? '')) ?: PHP_INT_MAX;
            if ($memberTime < $parentTime || ($memberTime === $parentTime && (int) $member['id'] < (int) $members[$parentIndex]['id'])) {
                $parentIndex = $index;
            }
        }
    }

    $parent = $members[$parentIndex];
    unset($members[$parentIndex]);
    $householdGroup['parent'] = $parent;
    $householdGroup['children'] = array_values($members);
}
unset($householdGroup);

$householdSearchIndex = static function (array $householdGroup) use ($residentSearchIndex): string {
    $parts = [$residentSearchIndex($householdGroup['parent'])];
    foreach ($householdGroup['children'] as $child) {
        $parts[] = $residentSearchIndex($child);
    }

    return implode(' ', $parts);
};

$residentRows = [];
$seenHouseholds = [];
foreach ($residents as $resident) {
    $householdKey = trim((string) ($resident['household_number'] ?? ''));
    if ($householdKey === '') {
        $residentRows[] = ['type' => 'single', 'resident' => $resident];
        continue;
    }
    if (isset($seenHouseholds[$householdKey])) {
        continue;
    }
    $seenHouseholds[$householdKey] = true;
    $householdGroup = $householdGroups[$householdKey];
    $residentRows[] = [
        'type' => $householdGroup['children'] ? 'group' : 'single',
        'resident' => $householdGroup['parent'],
        'group' => $householdGroup,
    ];
}
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="csrf-token" content="<?= $esc($csrf) ?>">
  <meta http-equiv="Cache-Control" content="no-cache, no-store, must-revalidate">
  <meta http-equiv="Pragma" content="no-cache">
  <meta http-equiv="Expires" content="0">
  <title>Residents - E-Barangay Official</title>
  <link rel="icon" type="image/png" href="<?= url('assets/auth/eb-logo-icon.png') ?>">
  <link rel="apple-touch-icon" href="<?= url('assets/auth/eb-logo-icon.png') ?>">
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">

  
  <link rel="stylesheet" href="<?= url('assets/official/libs/bootstrap/css/bootstrap.min.css') ?>">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
  
  <link rel="stylesheet" href="<?= url('assets/official/css/ebarangay.css') . '?v=' . filemtime(FCPATH . 'assets/official/css/ebarangay.css') ?>">
  <style>
    @media (max-width: 575.98px) {
      #addResidentModal .modal-dialog {
        margin: 0;
        max-height: 100vh;
      }
      #addResidentModal .modal-content {
        height: 100vh;
        max-height: 100vh;
        border-radius: 0;
        overflow: hidden;
      }
      #addResidentModal .modal-body {
        flex: 1 1 auto;
        min-height: 0;
        max-height: none;
        padding: 1rem;
        overflow-y: auto;
        -webkit-overflow-scrolling: touch;
      }
      #addResidentModal .modal-footer {
        position: sticky;
        bottom: 0;
        z-index: 2;
        background: rgba(255, 255, 255, 0.96);
        flex-shrink: 0;
      }
    }
    .household-group-row { cursor: pointer; }
    .household-toggle {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      width: 28px;
      height: 28px;
      padding: 0;
      border: 1px solid var(--eb-border);
      border-radius: 50%;
      background: var(--eb-surface);
      color: var(--eb-text-muted);
      flex-shrink: 0;
      transition: background-color 0.15s ease, border-color 0.15s ease;
    }
    .household-toggle:hover { background: var(--eb-surface-muted); border-color: #cbd5e1; }
    .household-toggle .bi { font-size: 0.75rem; transition: transform 0.24s ease; }
    .household-group-row.is-open .household-toggle .bi { transform: rotate(90deg); }
    .household-member-count {
      padding: 0.22rem 0.5rem;
      font-size: 0.66rem;
      font-weight: 700;
      color: #1f4d3a;
      background: #e8f5ee;
      border: 1px solid #cfe8db;
      border-radius: 999px;
    }
    .household-panel-row > td {
      padding: 0 !important;
      background: rgba(248, 250, 252, 0.5);
    }
    .household-members-collapse {
      max-height: 0;
      overflow: hidden;
      transition: max-height 0.3s ease;
    }
    .household-members-panel { padding: 0.3rem 0; }
    .household-member {
      display: grid;
      grid-template-columns: minmax(220px, 1.4fr) minmax(145px, 0.8fr) minmax(110px, 0.6fr) auto;
      gap: 1rem;
      align-items: center;
      padding: 0.9rem 1.5rem 0.9rem 4.85rem;
      border-top: 1px solid rgba(226, 232, 240, 0.8);
    }
    .household-member:first-child { border-top: 0; }
    .household-member-person {
      display: flex;
      align-items: center;
      gap: 0.7rem;
      min-width: 0;
    }
    .household-member-person > div { min-width: 0; }
    .household-member-person .fw-semibold,
    .household-member-person .resident-meta {
      overflow: hidden;
      text-overflow: ellipsis;
      white-space: nowrap;
    }
    .household-member-contact,
    .household-member-registered {
      font-size: 0.82rem;
      color: var(--eb-text-muted);
    }
    .household-member-actions { justify-self: end; }
    .household-lookup-status {
      margin-top: 0.4rem;
      font-size: 0.78rem;
      color: var(--eb-text-muted);
    }
    .household-parent-card {
      margin-top: 0.55rem;
      padding: 0.65rem 0.85rem;
      font-size: 0.84rem;
      background: #f4faf7;
      border: 1px solid #d7ebe1;
      border-radius: 0.55rem;
    }
    @media (max-width: 767.98px) {
      .household-member {
        grid-template-columns: 1fr auto;
        padding-left: 1.5rem;
      }
      .household-member-contact,
      .household-member-registered { display: none; }
    }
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
      
      <!-- ACTIVE HIGHLIGHT I2 SA RESIDENTS -->
      <a class="nav-link active" href="<?= url('official/residents') ?>">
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
          <h5>Residents</h5>
          <small>Municipality of Nasugbu - Barangay Bucana</small>
        </div>
      </div>
    </div>

    <div class="eb-content">
      <?php if ($residentActionNotice !== ''): ?>
        <div class="alert alert-success py-2" role="alert"><?= $esc($residentActionNotice) ?></div>
      <?php endif; ?>
      <?php if ($residentActionError !== ''): ?>
        <div class="alert alert-danger py-2" role="alert"><?= $esc($residentActionError) ?></div>
      <?php endif; ?>

      <div class="d-flex flex-wrap justify-content-between align-items-center gap-3 mb-4">
        <form class="search-box" method="get" action="<?= url('official/residents') ?>" role="search">
          <i class="bi bi-search"></i>
          <input type="search" name="q" value="<?= $esc($residentSearch) ?>" placeholder="Search name, code, email, or address..." aria-label="Search residents">
        </form>
        <div class="d-flex align-items-center gap-2">
          <button class="btn btn-outline-secondary fw-semibold" type="button" data-bs-toggle="modal" data-bs-target="#archivedResidentsModal">
            <i class="bi bi-archive me-1"></i> Archive
            <span class="badge bg-secondary ms-1"><?= count($archivedResidents) ?></span>
          </button>
          <form method="post" action="<?= url('official/reports') ?>" class="d-inline">
            <input type="hidden" name="action" value="generate">
            <input type="hidden" name="report" value="residents">
            <input type="hidden" name="csrf_token" value="<?= $esc($csrf) ?>">
            <button type="submit" class="btn btn-primary fw-semibold">
              <i class="bi bi-file-earmark-text me-1"></i> Generate Report
            </button>
          </form>
          <button class="btn btn-success fw-semibold" type="button" data-bs-toggle="modal" data-bs-target="#addResidentModal">
            <i class="bi bi-plus-lg me-1"></i> Add Resident
          </button>
        </div>
      </div>
      
      <div class="table-card">
        <!-- table-scrollbar -->
        <div class="table-responsive table-scrollable">
          <table class="residents-table">
            <thead>
              <tr>
                <th>Resident</th>
                <th>Contact</th>
                <th>Household</th>
                <th>Registered</th>
                <th>Action</th>
              </tr>
            </thead>
            <tbody>
              <?php if ($residentRows): ?>
                <?php foreach ($residentRows as $residentRow): ?>
                  <?php
                    $resident = $residentRow['resident'];
                    $isHouseholdGroup = $residentRow['type'] === 'group';
                    $householdChildren = $isHouseholdGroup ? $residentRow['group']['children'] : [];
                    $householdKey = $isHouseholdGroup ? trim((string) ($resident['household_number'] ?? '')) : '';
                    $toggleId = 'household-members-' . substr(md5($householdKey), 0, 10);
                    $canDelete = (int) $resident['user_id'] !== (int) current_user_id() && $resident['role_code'] === 'resident';
                    $searchIndex = $isHouseholdGroup
                        ? $householdSearchIndex($residentRow['group'])
                        : $residentSearchIndex($resident);
                  ?>
                  <tr class="resident-row<?= $isHouseholdGroup ? ' household-group-row' : '' ?>" data-resident-row data-search="<?= $esc($searchIndex) ?>"<?= $isHouseholdGroup ? ' data-household-key="' . $esc($householdKey) . '"' : '' ?>>
                    <td>
                      <div class="resident-person">
                        <?php if ($isHouseholdGroup): ?>
                          <button type="button" class="household-toggle" aria-expanded="false" aria-controls="<?= $esc($toggleId) ?>" aria-label="Toggle <?= $esc($householdKey) ?> household members">
                            <i class="bi bi-chevron-right"></i>
                          </button>
                        <?php endif; ?>
                        <span class="resident-avatar"><?= $esc($resident['initial']) ?></span>
                        <div>
                          <div class="fw-semibold d-flex align-items-center gap-2 flex-wrap">
                            <span><?= $esc($resident['full_name']) ?></span>
                            <?php if ($isHouseholdGroup): ?>
                              <span class="badge household-member-count"><?= count($householdChildren) ?> member<?= count($householdChildren) === 1 ? '' : 's' ?></span>
                            <?php endif; ?>
                          </div>
                          <div class="resident-meta">
                            <?= $esc($resident['resident_code']) ?><?= $resident['email'] !== '' ? ' · ' . $esc($resident['email']) : '' ?>
                          </div>
                        </div>
                      </div>
                    </td>
                    <td>
                      <?= $resident['phone'] !== '' ? $esc($resident['phone']) : '<span class="text-muted">No contact number</span>' ?>
                    </td>
                    <td>
                      <?php if ($resident['household_number'] !== null && $resident['household_number'] !== ''): ?>
                        <?= $esc($resident['household_number']) ?>
                      <?php else: ?>
                        <span class="text-muted">—</span>
                      <?php endif; ?>
                    </td>
                    <td><?= $esc(date('M j, Y', strtotime($resident['created_at']))) ?></td>
                    <td>
                      <div class="d-flex align-items-center gap-2 flex-wrap">
                        <?php if ($canDelete): ?>
                          <form method="post" action="<?= url('official/residents') ?>" class="d-inline" onsubmit="return confirm('Move this resident to the archive? You can restore within 30 days.');">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="csrf_token" value="<?= $esc($csrf) ?>">
                            <input type="hidden" name="resident_id" value="<?= $resident['id'] ?>">
                            <input type="hidden" name="q" value="<?= $esc($residentSearch) ?>">
                            <button type="submit" class="btn btn-danger btn-sm fw-semibold">
                              Delete
                            </button>
                          </form>
                        <?php endif; ?>
                      </div>
                    </td>
                  </tr>
                  <?php if ($isHouseholdGroup): ?>
                    <tr class="household-panel-row" data-household-panel="<?= $esc($householdKey) ?>">
                      <td colspan="5">
                        <div class="household-members-collapse" id="<?= $esc($toggleId) ?>">
                          <div class="household-members-panel">
                            <?php foreach ($householdChildren as $child): ?>
                              <?php
                                $childCanDelete = (int) $child['user_id'] !== (int) current_user_id() && $child['role_code'] === 'resident';
                              ?>
                              <div class="household-member" data-member-search="<?= $esc($residentSearchIndex($child)) ?>">
                                <div class="household-member-person">
                                  <span class="resident-avatar"><?= $esc($child['initial']) ?></span>
                                  <div>
                                    <div class="fw-semibold"><?= $esc($child['full_name']) ?></div>
                                    <div class="resident-meta">
                                      <?= $esc($child['resident_code']) ?><?= $child['email'] !== '' ? ' · ' . $esc($child['email']) : '' ?>
                                    </div>
                                  </div>
                                </div>
                                <div class="household-member-contact">
                                  <?= $child['phone'] !== '' ? $esc($child['phone']) : '<span class="text-muted">No contact number</span>' ?>
                                </div>
                                <div class="household-member-registered">
                                  <?= $esc(date('M j, Y', strtotime($child['created_at']))) ?>
                                </div>
                                <div class="household-member-actions">
                                  <?php if ($childCanDelete): ?>
                                    <form method="post" action="<?= url('official/residents') ?>" class="d-inline" onsubmit="return confirm('Move this resident to the archive? You can restore within 30 days.');">
                                      <input type="hidden" name="action" value="delete">
                                      <input type="hidden" name="csrf_token" value="<?= $esc($csrf) ?>">
                                      <input type="hidden" name="resident_id" value="<?= $child['id'] ?>">
                                      <input type="hidden" name="q" value="<?= $esc($residentSearch) ?>">
                                      <button type="submit" class="btn btn-outline-danger btn-sm fw-semibold">
                                        Delete
                                      </button>
                                    </form>
                                  <?php endif; ?>
                                </div>
                              </div>
                            <?php endforeach; ?>
                          </div>
                        </div>
                      </td>
                    </tr>
                  <?php endif; ?>
                <?php endforeach; ?>
              <?php endif; ?>
              <tr data-resident-empty<?= $residentRows ? ' style="display: none;"' : '' ?>>
                <td colspan="5" class="text-center text-muted py-4">
                  <?= $residentSearch !== '' ? 'No residents match your search.' : 'No residents found.' ?>
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>

  <div class="modal fade" id="archivedResidentsModal" tabindex="-1" aria-labelledby="archivedResidentsModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-xl modal-dialog-centered modal-dialog-scrollable">
      <div class="modal-content">
        <div class="modal-header align-items-start">
          <div>
            <h5 class="modal-title" id="archivedResidentsModalLabel">Archived residents</h5>
            <div class="small text-muted mt-1">Deleted residents are permanently removed after <?= (int) $residentArchiveDays ?> days.</div>
          </div>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <div class="modal-body">
          <div class="table-card">
            <div class="table-responsive table-scrollable">
              <table class="residents-table">
                <thead>
                  <tr>
                    <th>Resident</th>
                    <th>Contact</th>
                    <th>Archived</th>
                    <th>Time left</th>
                    <th>Action</th>
                  </tr>
                </thead>
                <tbody>
                  <?php if ($archivedResidents): ?>
                    <?php foreach ($archivedResidents as $archived): ?>
                      <tr>
                        <td>
                          <div class="resident-person">
                            <span class="resident-avatar"><?= $esc($archived['initial']) ?></span>
                            <div>
                              <div class="fw-semibold"><?= $esc($archived['full_name']) ?></div>
                              <div class="resident-meta"><?= $esc($archived['resident_code']) ?></div>
                            </div>
                          </div>
                        </td>
                        <td><?= $archived['email'] !== '' ? $esc($archived['email']) : '<span class="text-muted">No email</span>' ?></td>
                        <td><?= $esc(date('M j, Y', strtotime($archived['deleted_at']))) ?></td>
                        <td><?= (int) $archived['days_remaining'] ?> day<?= (int) $archived['days_remaining'] === 1 ? '' : 's' ?></td>
                        <td>
                          <form method="post" action="<?= url('official/residents') ?>" class="d-inline" onsubmit="return confirm('Restore this resident?');">
                            <input type="hidden" name="action" value="restore">
                            <input type="hidden" name="csrf_token" value="<?= $esc($csrf) ?>">
                            <input type="hidden" name="resident_id" value="<?= $archived['id'] ?>">
                            <input type="hidden" name="q" value="<?= $esc($residentSearch) ?>">
                            <button type="submit" class="btn btn-success btn-sm fw-semibold">
                              <i class="bi bi-arrow-counterclockwise me-1"></i> Restore
                            </button>
                          </form>
                        </td>
                      </tr>
                    <?php endforeach; ?>
                  <?php else: ?>
                    <tr><td colspan="5" class="text-center text-muted py-4">No archived residents.</td></tr>
                  <?php endif; ?>
                </tbody>
              </table>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
    </div>
  </div>

  <div class="modal fade" id="addResidentModal" tabindex="-1" aria-labelledby="addResidentModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable" style="max-height: calc(100vh - 1rem); margin: 0.5rem auto;">
      <div class="modal-content" style="max-height: calc(100vh - 1rem); display: flex; flex-direction: column; overflow: hidden;">
        <form id="add-resident-form" novalidate>
          <div class="modal-header align-items-start" style="flex-shrink: 0;">
            <div>
              <h5 class="modal-title" id="addResidentModalLabel">Add resident</h5>
              <div class="small text-muted mt-1">
                Resident code: <span class="fw-bold text-dark" id="add-resident-code">Loading&hellip;</span>
              </div>
            </div>
            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
          </div>
          <div class="modal-body" style="flex: 1 1 auto; min-height: 0; max-height: calc(100vh - 180px); overflow-y: auto; -webkit-overflow-scrolling: touch;">
            <div class="alert alert-danger py-2 d-none" id="add-resident-error" role="alert"></div>
            <div class="alert alert-success py-2 d-none" id="add-resident-success" role="alert"></div>
            <div class="row g-3">
              <div class="col-12">
                <label class="form-label" for="ar-household">Household number</label>
                <input class="form-control" id="ar-household" name="household_number" maxlength="40" placeholder="e.g. HH-02346" autocomplete="off">
                <div class="household-lookup-status" id="ar-household-status" aria-live="polite">Enter the parent's household number to load the parent and address.</div>
                <div class="household-parent-card d-none" id="ar-household-parent" role="status" aria-live="polite">
                  <div class="d-flex align-items-center gap-2 flex-wrap">
                    <span class="text-muted">Parent:</span>
                    <strong id="ar-household-parent-name"></strong>
                    <span class="badge household-member-count d-none" id="ar-household-parent-count"></span>
                  </div>
                  <div class="small text-muted mt-1" id="ar-household-parent-address"></div>
                </div>
              </div>
              <div class="col-12 col-md-4">
                <label class="form-label" for="ar-first-name">First name</label>
                <input class="form-control" id="ar-first-name" name="first_name" autocomplete="given-name" maxlength="80" required>
              </div>
              <div class="col-12 col-md-4">
                <label class="form-label" for="ar-middle-name">Middle name</label>
                <input class="form-control" id="ar-middle-name" name="middle_name" autocomplete="additional-name" maxlength="80" placeholder="Optional">
              </div>
              <div class="col-12 col-md-4">
                <label class="form-label" for="ar-last-name">Last name</label>
                <input class="form-control" id="ar-last-name" name="last_name" autocomplete="family-name" maxlength="80" required>
              </div>
              <div class="col-12 col-md-4">
                <label class="form-label" for="ar-suffix">Suffix</label>
                <input class="form-control" id="ar-suffix" name="suffix" autocomplete="honorific-suffix" maxlength="20" placeholder="e.g. Jr., III">
              </div>
              <div class="col-12 col-md-4">
                <label class="form-label" for="ar-birth-date">Date of birth</label>
                <input class="form-control" id="ar-birth-date" name="birth_date" type="date" autocomplete="bday" max="<?= date('Y-m-d') ?>" required>
              </div>
              <div class="col-12 col-md-4">
                <label class="form-label" for="ar-sex">Sex</label>
                <select class="form-select" id="ar-sex" name="sex" required>
                  <option value="">Select</option>
                  <option value="male">Male</option>
                  <option value="female">Female</option>
                </select>
              </div>
              <div class="col-12 col-md-4">
                <label class="form-label" for="ar-civil-status">Civil status</label>
                <select class="form-select" id="ar-civil-status" name="civil_status" required>
                  <option value="">Select</option>
                  <option value="single">Single</option>
                  <option value="married">Married</option>
                  <option value="widowed">Widowed</option>
                  <option value="separated">Separated</option>
                  <option value="annulled">Annulled</option>
                </select>
              </div>
              <div class="col-12 col-md-4">
                <label class="form-label" for="ar-phone">Phone number</label>
                <input class="form-control" id="ar-phone" name="phone" type="tel" autocomplete="tel" placeholder="09XX XXX XXXX">
              </div>
              <div class="col-12 col-md-6">
                <label class="form-label" for="ar-email">Email address <span class="text-muted fw-normal">(optional)</span></label>
                <input class="form-control" id="ar-email" name="email" type="email" autocomplete="email" maxlength="190" placeholder="Optional">
              </div>
              <div class="col-12 col-md-6">
                <label class="form-label" for="ar-address">Complete address</label>
                <input class="form-control" id="ar-address" name="address_line" autocomplete="street-address" maxlength="255" placeholder="Auto-filled from the parent's household" required>
              </div>
            </div>
          </div>
          <div class="modal-footer" style="flex-shrink: 0;">
            <button type="button" class="btn btn-light border" data-bs-dismiss="modal">Cancel</button>
            <button type="submit" class="btn btn-success fw-semibold" id="add-resident-submit">
              <i class="bi bi-person-plus me-1"></i> Save resident
            </button>
          </div>
        </form>
      </div>
    </div>
  </div>

  <!-- Bootstrap JS -->
  <script src="<?= url('assets/official/libs/bootstrap/js/bootstrap.bundle.min.js') ?>"></script>
  <script>window.EB_BASE = <?= json_encode(url('')) ?>;</script>
  <script src="<?= url('assets/official/js/app.js') . '?v=' . filemtime(FCPATH . 'assets/official/js/app.js') ?>"></script>
</body>
</html>