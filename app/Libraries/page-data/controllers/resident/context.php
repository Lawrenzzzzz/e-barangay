<?php
declare(strict_types=1);

function resident_page_context(string $loginPath = 'login'): array
{
    $currentUser = active_account();
    if ($currentUser === null) {
        eb_redirect($loginPath);
    }

    $roleCode = (string) ($currentUser['role_code'] ?? '');
    if (in_array($roleCode, ['admin', 'captain', 'super_admin'], true)) {
        eb_redirect('admin/dashboard');
    }
    if (in_array($roleCode, ['official', 'staff', 'kagawad', 'secretary', 'treasurer'], true)) {
        eb_redirect('official/dashboard');
    }

    $userId = (int) ($currentUser['user_id'] ?? 0);
    if ($userId > 0 && resident_needs_profile($userId)) {
        eb_redirect('onboarding');
    }

    $esc = static function ($value): string {
        return htmlspecialchars((string) $value, ENT_QUOTES, 'UTF-8');
    };

    $userFullName = trim((string) ($currentUser['full_name'] ?? ''));
    $nameParts = $userFullName === '' ? [] : (preg_split('/\s+/', $userFullName) ?: []);
    $userFirstName = $nameParts[0] ?? 'Resident';

    $userInitials = '';
    foreach ($nameParts as $namePart) {
        if ($namePart === '') {
            continue;
        }
        $userInitials .= strtoupper(substr($namePart, 0, 1));
        if (strlen($userInitials) >= 2) {
            break;
        }
    }
    if ($userInitials === '') {
        $userInitials = 'R';
    }

    $userResidentCode = trim((string) ($currentUser['resident_code'] ?? ''));
    $userHousehold = trim((string) ($currentUser['household_number'] ?? ''));
    $userAddress = trim((string) ($currentUser['address_line'] ?? ''));
    $userEmail = trim((string) ($currentUser['email'] ?? ''));

    $userAvatarFile = trim((string) ($currentUser['avatar_filename'] ?? ''));
    $userAvatarUrl = $userAvatarFile !== ''
        ? url('assets/uploads/avatars/' . rawurlencode($userAvatarFile))
        : '';

    $csrf = eb_csrf_token();

    return compact(
        'currentUser',
        'esc',
        'csrf',
        'userFullName',
        'userFirstName',
        'userInitials',
        'userResidentCode',
        'userHousehold',
        'userAddress',
        'userEmail',
        'userAvatarUrl'
    );
}
