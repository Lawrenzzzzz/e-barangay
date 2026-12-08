<?php
declare(strict_types=1);

require_once dirname(__DIR__, 2) . '/bootstrap.php';
require_once __DIR__ . '/guard.php';

if (!can((int) current_user_id(), PERMISSION_MANAGE_PROJECTS)) {
    eb_redirect('official/dashboard');
}

$projects = list_projects();
$currentYear = (int) date('Y');
$sectorAllocations = project_sector_allocations($currentYear);
$settingsProfile = barangay_profile_record();
