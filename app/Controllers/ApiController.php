<?php

namespace App\Controllers;

class ApiController extends LegacyController
{
    public function handle(string $endpoint): string
    {
        $endpoint = strtolower($endpoint);
        if (! preg_match('/^[a-z0-9-]+$/', $endpoint) || ! is_file(APP_BACKEND . '/api/' . $endpoint . '.php')) {
            json_error('The requested endpoint does not exist.', 404);
        }

        require_once APP_BACKEND . '/api/' . $endpoint . '.php';

        return '';
    }
}
