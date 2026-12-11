<?php

declare(strict_types=1);

// Auto-generated delegating wrappers -> App\Models\BudgetModel

function budget_sectors(): array
{
    return (new \App\Models\BudgetModel())->budget_sectors(...func_get_args());
}

function budget_years(): array
{
    return (new \App\Models\BudgetModel())->budget_years(...func_get_args());
}

function budget_row(int $year): ?array
{
    return (new \App\Models\BudgetModel())->budget_row(...func_get_args());
}

function ensure_budget(int $year, ?int $userId = null): array
{
    return (new \App\Models\BudgetModel())->ensure_budget(...func_get_args());
}

function get_budget(int $year): array
{
    return (new \App\Models\BudgetModel())->get_budget(...func_get_args());
}

function normalize_budget_allocations(array $allocations): array
{
    return (new \App\Models\BudgetModel())->normalize_budget_allocations(...func_get_args());
}

function add_budget_total(int $year, float $amount, ?int $userId = null): array
{
    return (new \App\Models\BudgetModel())->add_budget_total(...func_get_args());
}

function save_budget_allocations(int $year, array $allocations, ?int $userId = null): array
{
    return (new \App\Models\BudgetModel())->save_budget_allocations(...func_get_args());
}
