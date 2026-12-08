<?php

declare(strict_types=1);

// Auto-generated delegating wrappers -> App\Models\ProjectModel

function project_sectors(): array
{
    return (new \App\Models\ProjectModel())->project_sectors(...func_get_args());
}

function project_statuses(): array
{
    return (new \App\Models\ProjectModel())->project_statuses(...func_get_args());
}

function project_status_meta(string $status): array
{
    return (new \App\Models\ProjectModel())->project_status_meta(...func_get_args());
}

function project_sector_allocations(int $year): array
{
    return (new \App\Models\ProjectModel())->project_sector_allocations(...func_get_args());
}

function project_details(array $row): array
{
    return (new \App\Models\ProjectModel())->project_details(...func_get_args());
}

function list_projects(): array
{
    return (new \App\Models\ProjectModel())->list_projects(...func_get_args());
}

function find_project(int $projectId): ?array
{
    return (new \App\Models\ProjectModel())->find_project(...func_get_args());
}

function project_budget_sector(string $sector): ?string
{
    return (new \App\Models\ProjectModel())->project_budget_sector(...func_get_args());
}

function adjust_project_disbursement(array $project, float $delta, ?int $userId = null): void
{
    (new \App\Models\ProjectModel())->adjust_project_disbursement(...func_get_args());
}

function create_project(array $input, int $userId): array
{
    return (new \App\Models\ProjectModel())->create_project(...func_get_args());
}

function update_project(array $input, ?int $userId = null): array
{
    return (new \App\Models\ProjectModel())->update_project(...func_get_args());
}

function save_project_implementation_report(array $project, array $report, string $start, string $target, ?int $userId = null): int
{
    return (new \App\Models\ProjectModel())->save_project_implementation_report(...func_get_args());
}
