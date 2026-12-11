<?php

declare(strict_types=1);

// Auto-generated delegating wrappers -> App\Models\AttendanceModel

const ATTENDANCE_OPERATOR_ROLES = ['admin', 'captain', 'super_admin'];

function attendance_payload(int $userId): string
{
    return (new \App\Models\AttendanceModel())->attendance_payload(...func_get_args());
}

function attendance_verify(string $payload): ?int
{
    return (new \App\Models\AttendanceModel())->attendance_verify(...func_get_args());
}

function attendance_account_eligible(array $account): bool
{
    return (new \App\Models\AttendanceModel())->attendance_account_eligible(...func_get_args());
}

function attendance_account(int $userId): ?array
{
    return (new \App\Models\AttendanceModel())->attendance_account(...func_get_args());
}

function attendance_position_label(array $account): string
{
    return (new \App\Models\AttendanceModel())->attendance_position_label(...func_get_args());
}

function attendance_scan(int $userId, int $scannedByUserId): array
{
    return (new \App\Models\AttendanceModel())->attendance_scan(...func_get_args());
}

function attendance_hours(?string $timeIn, ?string $timeOut): ?string
{
    return (new \App\Models\AttendanceModel())->attendance_hours(...func_get_args());
}

function attendance_normalize_date(?string $date): string
{
    return (new \App\Models\AttendanceModel())->attendance_normalize_date(...func_get_args());
}

function attendance_official_accounts(): array
{
    return (new \App\Models\AttendanceModel())->attendance_official_accounts(...func_get_args());
}

function attendance_officials_for_date(string $date, ?int $officialId = null): array
{
    return (new \App\Models\AttendanceModel())->attendance_officials_for_date(...func_get_args());
}

function attendance_official_history(int $officialId): array
{
    return (new \App\Models\AttendanceModel())->attendance_official_history(...func_get_args());
}

function attendance_today(): array
{
    return (new \App\Models\AttendanceModel())->attendance_today(...func_get_args());
}
