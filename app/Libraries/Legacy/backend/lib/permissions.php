<?php

declare(strict_types=1);

// Auto-generated delegating wrappers -> App\Models\PermissionModel

const PERMISSION_MANAGE_PROJECTS = 'projects.manage';
const PERMISSION_MANAGE_BUDGET = 'budget.manage';

function admin_role_codes(): array
{
    return (new \App\Models\PermissionModel())->admin_role_codes(...func_get_args());
}

function normalize_position_label(?string $value): string
{
    return (new \App\Models\PermissionModel())->normalize_position_label(...func_get_args());
}

function is_secretary_account(array $account): bool
{
    return (new \App\Models\PermissionModel())->is_secretary_account(...func_get_args());
}

function is_treasurer_account(array $account): bool
{
    return (new \App\Models\PermissionModel())->is_treasurer_account(...func_get_args());
}

function can(int $userId, string $permission): bool
{
    return (new \App\Models\PermissionModel())->can(...func_get_args());
}

function grant_permission(int $userId, string $permission, ?int $grantedBy): void
{
    (new \App\Models\PermissionModel())->grant_permission(...func_get_args());
}

function require_permission_json(int $userId, string $permission): void
{
    (new \App\Models\PermissionModel())->require_permission_json(...func_get_args());
}
