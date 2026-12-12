<?php
declare(strict_types=1);

require_once dirname(__DIR__, 2) . '/bootstrap.php';

$csrf = eb_csrf_token();
$settingsProfile = barangay_profile_record();
$signupHouseholdPreview = next_household_number();
