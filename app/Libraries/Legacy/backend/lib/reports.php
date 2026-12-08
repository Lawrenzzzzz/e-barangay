<?php

declare(strict_types=1);

// Auto-generated delegating wrappers -> App\Models\ReportModel

function save_generated_report(array $report): int
{
    return (new \App\Models\ReportModel())->save_generated_report(...func_get_args());
}

function list_generated_reports(?int $year = null): array
{
    return (new \App\Models\ReportModel())->list_generated_reports(...func_get_args());
}

function list_report_years(): array
{
    return (new \App\Models\ReportModel())->list_report_years(...func_get_args());
}

function find_generated_report(int $reportId): ?array
{
    return (new \App\Models\ReportModel())->find_generated_report(...func_get_args());
}
