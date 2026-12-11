<?php
declare(strict_types=1);

require_once dirname(__DIR__, 2) . '/bootstrap.php';

$landingStats = public_landing_resident_stats();
$settingsProfile = barangay_profile_record();
$landingAnnouncements = list_announcements(3);
