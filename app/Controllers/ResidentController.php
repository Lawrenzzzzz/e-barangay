<?php

namespace App\Controllers;

class ResidentController extends LegacyController
{
    public function dashboard(): string
    {
        return $this->renderPage('resident/index', 'resident/dashboard');
    }

    public function documents(): string
    {
        return $this->renderPage('resident/documents', 'resident/documents');
    }

    public function track(): string
    {
        return $this->renderPage('resident/track', 'resident/track');
    }

    public function announcements(): string
    {
        return $this->renderPage('resident/announcements', 'resident/announcements');
    }

    public function projects(): string
    {
        return $this->renderPage('resident/projects', 'resident/projects');
    }

    public function blotter(): string
    {
        return $this->renderPage('resident/blotter', 'resident/blotter');
    }

    public function blotterReport(): string
    {
        return $this->renderPage('resident/blotter-report', 'resident/blotter-report');
    }

    public function settings(): string
    {
        return $this->renderPage('resident/settings', 'resident/settings');
    }
}
