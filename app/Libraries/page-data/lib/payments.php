<?php

declare(strict_types=1);

// Auto-generated delegating wrappers -> App\Models\PaymentModel

function payment_amount_label(float $amount): string
{
    return (new \App\Models\PaymentModel())->payment_amount_label(...func_get_args());
}

function payment_status_label(string $status): string
{
    return (new \App\Models\PaymentModel())->payment_status_label(...func_get_args());
}

function payment_status_badge_class(string $status): string
{
    return (new \App\Models\PaymentModel())->payment_status_badge_class(...func_get_args());
}

function payment_method_label(string $method): string
{
    return (new \App\Models\PaymentModel())->payment_method_label(...func_get_args());
}

function payment_details(array $row): array
{
    return (new \App\Models\PaymentModel())->payment_details(...func_get_args());
}

function official_payment_query(): string
{
    return (new \App\Models\PaymentModel())->official_payment_query(...func_get_args());
}

function list_official_payments(?string $search = null, int $limit = 200): array
{
    return (new \App\Models\PaymentModel())->list_official_payments(...func_get_args());
}

function list_payments_for_report(): array
{
    return (new \App\Models\PaymentModel())->list_payments_for_report(...func_get_args());
}

function official_payment_stats(): array
{
    return (new \App\Models\PaymentModel())->official_payment_stats(...func_get_args());
}
