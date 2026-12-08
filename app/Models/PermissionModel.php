<?php

declare(strict_types=1);

namespace App\Models;

use DateTime;
use DateTimeImmutable;
use InvalidArgumentException;
use PDO;
use PDOException;
use RuntimeException;
use Throwable;
use PHPMailer\PHPMailer\Exception as MailException;
use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\SMTP as SMTPClient;

class PermissionModel extends BaseModel
{
public function admin_role_codes(): array
{
    return ['admin', 'captain', 'super_admin'];
}

public function normalize_position_label(?string $value): string
{
    $normalized = preg_replace('/\s+/', ' ', trim((string) $value));

    return strtolower($normalized ?? '');
}

public function is_secretary_account(array $account): bool
{
    $position = normalize_position_label($account['requested_position'] ?? null);

    return ($account['role_code'] ?? '') === 'secretary'
        || stripos((string) ($account['role_name'] ?? ''), 'secretary') !== false
        || $position === 'secretary'
        || $position === 'barangay secretary';
}

public function is_treasurer_account(array $account): bool
{
    $position = normalize_position_label($account['requested_position'] ?? null);

    return ($account['role_code'] ?? '') === 'treasurer'
        || stripos((string) ($account['role_name'] ?? ''), 'treasurer') !== false
        || $position === 'treasurer'
        || $position === 'barangay treasurer';
}

public function can(int $userId, string $permission): bool
{
    static $cache = [];

    $cacheKey = $userId . ':' . $permission;
    if (array_key_exists($cacheKey, $cache)) {
        return $cache[$cacheKey];
    }

    $account = account_details($userId);
    if ($account === null || ($account['account_status'] ?? '') !== 'active') {
        return $cache[$cacheKey] = false;
    }

    if (in_array($account['role_code'] ?? '', admin_role_codes(), true)) {
        return $cache[$cacheKey] = true;
    }

    $granted = false;
    try {
        $statement = db()->prepare(
            'SELECT 1 FROM user_permissions WHERE user_id = ? AND permission_code = ? LIMIT 1'
        );
        $statement->execute([$userId, $permission]);
        $granted = $statement->fetchColumn() !== false;
    } catch (PDOException $exception) {
        log_line('app.log', 'Permission lookup failed: ' . $exception->getMessage());
    }

    if (!$granted && $permission === PERMISSION_MANAGE_PROJECTS && is_secretary_account($account)) {
        return $cache[$cacheKey] = true;
    }

    if (!$granted && $permission === PERMISSION_MANAGE_BUDGET && is_treasurer_account($account)) {
        return $cache[$cacheKey] = true;
    }

    return $cache[$cacheKey] = $granted;
}

public function grant_permission(int $userId, string $permission, ?int $grantedBy): void
{
    try {
        $statement = db()->prepare(
            'INSERT IGNORE INTO user_permissions (user_id, permission_code, granted_by) VALUES (?, ?, ?)'
        );
        $statement->execute([$userId, $permission, $grantedBy]);
    } catch (PDOException $exception) {
        log_line('app.log', 'Permission grant failed: ' . $exception->getMessage());
    }
}

public function require_permission_json(int $userId, string $permission): void
{
    if (!can($userId, $permission)) {
        $message = $permission === PERMISSION_MANAGE_BUDGET
            ? 'You do not have permission to manage the budget.'
            : 'You do not have permission to manage projects.';
        json_error($message, 403);
    }
}
}
