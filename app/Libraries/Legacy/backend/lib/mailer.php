<?php

declare(strict_types=1);

// Auto-generated delegating wrappers -> App\Models\MailerModel

function send_email(string $to, string $subject, string $text, string $html = ''): array
{
    return (new \App\Models\MailerModel())->send_email(...func_get_args());
}
