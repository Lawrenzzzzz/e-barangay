<?php

declare(strict_types=1);

// Auto-generated delegating wrappers -> App\Models\DocumentModel

function document_types(): array
{
    return (new \App\Models\DocumentModel())->document_types(...func_get_args());
}

function document_type_by_code(string $code): ?array
{
    return (new \App\Models\DocumentModel())->document_type_by_code(...func_get_args());
}

function document_type_details(array $row): array
{
    return (new \App\Models\DocumentModel())->document_type_details(...func_get_args());
}

function document_fee_records(): array
{
    return (new \App\Models\DocumentModel())->document_fee_records(...func_get_args());
}

function save_document_fees(array $fees): array
{
    return (new \App\Models\DocumentModel())->save_document_fees(...func_get_args());
}

function document_request_status_label(string $status): string
{
    return (new \App\Models\DocumentModel())->document_request_status_label(...func_get_args());
}

function document_request_status_tone(string $status): string
{
    return (new \App\Models\DocumentModel())->document_request_status_tone(...func_get_args());
}

function document_request_progress(string $status): int
{
    return (new \App\Models\DocumentModel())->document_request_progress(...func_get_args());
}

function document_request_details(array $row): array
{
    return (new \App\Models\DocumentModel())->document_request_details(...func_get_args());
}

function document_request_query(): string
{
    return (new \App\Models\DocumentModel())->document_request_query(...func_get_args());
}

function document_request_by_id(int $requestId): ?array
{
    return (new \App\Models\DocumentModel())->document_request_by_id(...func_get_args());
}

function list_document_requests(int $userId, ?string $search = null, int $limit = 50): array
{
    return (new \App\Models\DocumentModel())->list_document_requests(...func_get_args());
}

function document_request_stats(int $userId): array
{
    return (new \App\Models\DocumentModel())->document_request_stats(...func_get_args());
}

function document_request_tab(string $tab): string
{
    return (new \App\Models\DocumentModel())->document_request_tab(...func_get_args());
}

function official_document_request_status_filter(string $tab): ?string
{
    return (new \App\Models\DocumentModel())->official_document_request_status_filter(...func_get_args());
}

function official_document_request_badge_class(string $status): string
{
    return (new \App\Models\DocumentModel())->official_document_request_badge_class(...func_get_args());
}

function official_document_request_transitions(string $status): array
{
    return (new \App\Models\DocumentModel())->official_document_request_transitions(...func_get_args());
}

function official_document_request_action_label(string $status): string
{
    return (new \App\Models\DocumentModel())->official_document_request_action_label(...func_get_args());
}

function official_document_request_action_class(string $status): string
{
    return (new \App\Models\DocumentModel())->official_document_request_action_class(...func_get_args());
}

function generate_cash_reference(): string
{
    return (new \App\Models\DocumentModel())->generate_cash_reference(...func_get_args());
}

function official_document_request_details(array $row): array
{
    return (new \App\Models\DocumentModel())->official_document_request_details(...func_get_args());
}

function official_document_request_query(): string
{
    return (new \App\Models\DocumentModel())->official_document_request_query(...func_get_args());
}

function list_official_document_requests(string $tab = 'all', ?string $search = null, int $limit = 200): array
{
    return (new \App\Models\DocumentModel())->list_official_document_requests(...func_get_args());
}

function official_document_request_stats(): array
{
    return (new \App\Models\DocumentModel())->official_document_request_stats(...func_get_args());
}

function update_official_document_request_status(int $requestId, string $newStatus, int $officialUserId): array
{
    return (new \App\Models\DocumentModel())->update_official_document_request_status(...func_get_args());
}

function claim_official_document_request(int $requestId, int $officialUserId, array $input): array
{
    return (new \App\Models\DocumentModel())->claim_official_document_request(...func_get_args());
}

function create_document_request(int $userId, array $input): array
{
    return (new \App\Models\DocumentModel())->create_document_request(...func_get_args());
}
