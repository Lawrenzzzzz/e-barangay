<?php

declare(strict_types=1);

// Auto-generated delegating wrappers -> App\Models\AuthModel

function user_accounts_source(): string
{
    return (new \App\Models\AuthModel())->user_accounts_source(...func_get_args());
}

function send_email_verification(string $rawEmail): array
{
    return (new \App\Models\AuthModel())->send_email_verification(...func_get_args());
}

function verify_email_code(int $verificationId, string $rawCode): array
{
    return (new \App\Models\AuthModel())->verify_email_code(...func_get_args());
}

function register_account(array $input): array
{
    return (new \App\Models\AuthModel())->register_account(...func_get_args());
}

function sign_in_user(string $rawEmail, string $password): array
{
    return (new \App\Models\AuthModel())->sign_in_user(...func_get_args());
}

function sign_out_user(): void
{
    (new \App\Models\AuthModel())->sign_out_user(...func_get_args());
}

function account_details(int $userId): ?array
{
    return (new \App\Models\AuthModel())->account_details(...func_get_args());
}

function request_password_reset(string $rawEmail): array
{
    return (new \App\Models\AuthModel())->request_password_reset(...func_get_args());
}

function complete_password_reset(string $token, string $password, string $confirmPassword): array
{
    return (new \App\Models\AuthModel())->complete_password_reset(...func_get_args());
}
