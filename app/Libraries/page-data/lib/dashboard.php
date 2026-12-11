<?php

declare(strict_types=1);

// Auto-generated delegating wrappers -> App\Models\DashboardModel

function admin_dashboard_money_label(float $amount): string
{
    return (new \App\Models\DashboardModel())->admin_dashboard_money_label(...func_get_args());
}

function admin_dashboard_relative_time(?string $datetime): string
{
    return (new \App\Models\DashboardModel())->admin_dashboard_relative_time(...func_get_args());
}

function admin_recent_official_logins(int $limit = 8): array
{
    return (new \App\Models\DashboardModel())->admin_recent_official_logins(...func_get_args());
}

function admin_dashboard_data(): array
{
    return (new \App\Models\DashboardModel())->admin_dashboard_data(...func_get_args());
}

function admin_dashboard_sample_years(array $recentOfficialLogins = []): array
{
    return (new \App\Models\DashboardModel())->admin_dashboard_sample_years(...func_get_args());
}

function public_landing_resident_stats(): array
{
    return (new \App\Models\DashboardModel())->public_landing_resident_stats(...func_get_args());
}
