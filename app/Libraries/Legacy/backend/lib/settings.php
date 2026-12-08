<?php

declare(strict_types=1);

// Auto-generated delegating wrappers -> App\Models\SettingsModel

function barangay_profile_record(): array
{
    return (new \App\Models\SettingsModel())->barangay_profile_record(...func_get_args());
}

function save_barangay_profile(int $userId, array $input): array
{
    return (new \App\Models\SettingsModel())->save_barangay_profile(...func_get_args());
}

function official_position_options(): array
{
    return (new \App\Models\SettingsModel())->official_position_options(...func_get_args());
}

function official_accounts_list(): array
{
    return (new \App\Models\SettingsModel())->official_accounts_list(...func_get_args());
}

function delete_official_account(int $actorUserId, int $officialUserId): array
{
    return (new \App\Models\SettingsModel())->delete_official_account(...func_get_args());
}

function create_official_account(int $createdByUserId, array $input): array
{
    return (new \App\Models\SettingsModel())->create_official_account(...func_get_args());
}

function change_account_password(int $userId, array $input): array
{
    return (new \App\Models\SettingsModel())->change_account_password(...func_get_args());
}

function update_account_profile(int $userId, array $input): array
{
    return (new \App\Models\SettingsModel())->update_account_profile(...func_get_args());
}
