<?php

declare(strict_types=1);

// Auto-generated delegating wrappers -> App\Models\ResidentModel

function resident_initial(string $name, string $fallback = 'R'): string
{
    return (new \App\Models\ResidentModel())->resident_initial(...func_get_args());
}

function official_resident_details(array $row): array
{
    return (new \App\Models\ResidentModel())->official_resident_details(...func_get_args());
}

function list_official_residents(?string $search = null, int $limit = 200): array
{
    return (new \App\Models\ResidentModel())->list_official_residents(...func_get_args());
}

function list_residents_for_report(): array
{
    return (new \App\Models\ResidentModel())->list_residents_for_report(...func_get_args());
}

function list_residents_for_blotter(int $excludeUserId = 0, int $limit = 500): array
{
    return (new \App\Models\ResidentModel())->list_residents_for_blotter(...func_get_args());
}

function official_barangay_chairman_name(string $fallback = ''): string
{
    return (new \App\Models\ResidentModel())->official_barangay_chairman_name(...func_get_args());
}

function resident_archive_retention_days(): int
{
    return (new \App\Models\ResidentModel())->resident_archive_retention_days(...func_get_args());
}

function delete_official_resident(int $residentId, int $officialUserId): array
{
    return (new \App\Models\ResidentModel())->delete_official_resident(...func_get_args());
}

function official_archived_resident_details(array $row): array
{
    return (new \App\Models\ResidentModel())->official_archived_resident_details(...func_get_args());
}

function list_archived_official_residents(?string $search = null, int $limit = 200): array
{
    return (new \App\Models\ResidentModel())->list_archived_official_residents(...func_get_args());
}

function restore_official_resident(int $residentId): array
{
    return (new \App\Models\ResidentModel())->restore_official_resident(...func_get_args());
}

function purge_expired_archived_residents(): int
{
    return (new \App\Models\ResidentModel())->purge_expired_archived_residents(...func_get_args());
}

function resident_code_for_user(int $userId): string
{
    return (new \App\Models\ResidentModel())->resident_code_for_user(...func_get_args());
}

function next_resident_code_preview(): string
{
    return (new \App\Models\ResidentModel())->next_resident_code_preview(...func_get_args());
}

function next_household_number(): string
{
    return (new \App\Models\ResidentModel())->next_household_number(...func_get_args());
}

function household_parent(string $householdNumber): ?array
{
    return (new \App\Models\ResidentModel())->household_parent(...func_get_args());
}

function create_official_resident(array $input): array
{
    return (new \App\Models\ResidentModel())->create_official_resident(...func_get_args());
}

function resident_profile_record(int $userId): ?array
{
    return (new \App\Models\ResidentModel())->resident_profile_record(...func_get_args());
}

function resident_can_complete_profile(array $account): bool
{
    return (new \App\Models\ResidentModel())->resident_can_complete_profile(...func_get_args());
}

function resident_needs_profile(int $userId): bool
{
    return (new \App\Models\ResidentModel())->resident_needs_profile(...func_get_args());
}

function resident_profile_payload(int $userId): array
{
    return (new \App\Models\ResidentModel())->resident_profile_payload(...func_get_args());
}

function save_resident_profile(int $userId, array $input): array
{
    return (new \App\Models\ResidentModel())->save_resident_profile(...func_get_args());
}

function official_resident_stats(): array
{
    return (new \App\Models\ResidentModel())->official_resident_stats(...func_get_args());
}

function official_resident_demographics(): array
{
    return (new \App\Models\ResidentModel())->official_resident_demographics(...func_get_args());
}

function official_resident_population_trend(int $years = 6): array
{
    return (new \App\Models\ResidentModel())->official_resident_population_trend(...func_get_args());
}
