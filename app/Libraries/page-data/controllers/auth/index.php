<?php
declare(strict_types=1);

require_once dirname(__DIR__, 2) . '/bootstrap.php';

$landingStats = public_landing_resident_stats();
$landingAnnouncements = list_announcements(3);
