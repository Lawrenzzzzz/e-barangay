<?php

declare(strict_types=1);

// Auto-generated delegating wrappers -> App\Models\BlotterModel

function blotter_status_label(string $status): string
{
    return (new \App\Models\BlotterModel())->blotter_status_label(...func_get_args());
}

function blotter_status_tone(string $status): string
{
    return (new \App\Models\BlotterModel())->blotter_status_tone(...func_get_args());
}

function blotter_status_note(string $status): string
{
    return (new \App\Models\BlotterModel())->blotter_status_note(...func_get_args());
}

function blotter_report_details(array $row): array
{
    return (new \App\Models\BlotterModel())->blotter_report_details(...func_get_args());
}

function blotter_report_by_id(int $reportId): ?array
{
    return (new \App\Models\BlotterModel())->blotter_report_by_id(...func_get_args());
}

function blotter_report_by_reference(int $userId, string $reference): ?array
{
    return (new \App\Models\BlotterModel())->blotter_report_by_reference(...func_get_args());
}

function list_blotter_reports(int $userId, ?string $search = null, int $limit = 50): array
{
    return (new \App\Models\BlotterModel())->list_blotter_reports(...func_get_args());
}

function blotter_stats(int $userId): array
{
    return (new \App\Models\BlotterModel())->blotter_stats(...func_get_args());
}

function list_blotter_reports_against(int $reportedUserId, ?string $search = null, int $limit = 50): array
{
    return (new \App\Models\BlotterModel())->list_blotter_reports_against(...func_get_args());
}

function blotter_stats_against(int $reportedUserId): array
{
    return (new \App\Models\BlotterModel())->blotter_stats_against(...func_get_args());
}

function resident_has_unresolved_blotter(int $userId): bool
{
    return (new \App\Models\BlotterModel())->resident_has_unresolved_blotter(...func_get_args());
}

function official_blotter_badge_class(string $status): string
{
    return (new \App\Models\BlotterModel())->official_blotter_badge_class(...func_get_args());
}

function official_blotter_status_label(string $status): string
{
    return (new \App\Models\BlotterModel())->official_blotter_status_label(...func_get_args());
}

function official_blotter_next_action(string $status): ?array
{
    return (new \App\Models\BlotterModel())->official_blotter_next_action(...func_get_args());
}

function official_blotter_report_details(array $row): array
{
    return (new \App\Models\BlotterModel())->official_blotter_report_details(...func_get_args());
}

function list_official_blotter_reports(?string $search = null, int $limit = 200): array
{
    return (new \App\Models\BlotterModel())->list_official_blotter_reports(...func_get_args());
}

function official_blotter_stats(): array
{
    return (new \App\Models\BlotterModel())->official_blotter_stats(...func_get_args());
}

function update_official_blotter_status(int $reportId, string $newStatus, int $officialUserId): array
{
    return (new \App\Models\BlotterModel())->update_official_blotter_status(...func_get_args());
}

function create_blotter_report(int $userId, array $input): array
{
    return (new \App\Models\BlotterModel())->create_blotter_report(...func_get_args());
}
