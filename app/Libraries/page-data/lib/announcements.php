<?php

declare(strict_types=1);

// Auto-generated delegating wrappers -> App\Models\AnnouncementModel

function announcement_types(): array
{
    return (new \App\Models\AnnouncementModel())->announcement_types(...func_get_args());
}

function announcement_type_label(string $type): string
{
    return (new \App\Models\AnnouncementModel())->announcement_type_label(...func_get_args());
}

function announcement_type_tone(string $type): string
{
    return (new \App\Models\AnnouncementModel())->announcement_type_tone(...func_get_args());
}

function announcement_badge_class(string $type): string
{
    return (new \App\Models\AnnouncementModel())->announcement_badge_class(...func_get_args());
}

function announcement_accent_color(string $type): string
{
    return (new \App\Models\AnnouncementModel())->announcement_accent_color(...func_get_args());
}

function announcement_details(array $row): array
{
    return (new \App\Models\AnnouncementModel())->announcement_details(...func_get_args());
}

function list_announcements(int $limit = 0): array
{
    return (new \App\Models\AnnouncementModel())->list_announcements(...func_get_args());
}

function create_announcement(array $input, int $userId): array
{
    return (new \App\Models\AnnouncementModel())->create_announcement(...func_get_args());
}

function delete_announcement(int $announcementId, int $userId): array
{
    return (new \App\Models\AnnouncementModel())->delete_announcement(...func_get_args());
}
