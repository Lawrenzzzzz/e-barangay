<?php

namespace App\Controllers;

class OfficialController extends LegacyController
{
    public function dashboard(): string
    {
        return $this->renderPage('official/dashboard', 'official/dashboard');
    }

    public function residents(): string
    {
        return $this->renderPage('official/residents', 'official/residents');
    }

    public function documentRequests(): string
    {
        return $this->renderPage('official/document-requests', 'official/document-requests');
    }

    public function documentFees(): string
    {
        return $this->renderPage('official/document-fees', 'official/document-fees');
    }

    public function blotter(): string
    {
        return $this->renderPage('official/blotter', 'official/blotter');
    }

    public function announcements(): string
    {
        return $this->renderPage('official/announcements', 'official/announcements');
    }

    public function payments(): string
    {
        return $this->renderPage('official/payments', 'official/payments');
    }

    public function projects(): string
    {
        return $this->renderPage('official/projects', 'official/projects');
    }

    public function budget(): string
    {
        return $this->renderPage('official/budget', 'official/budget');
    }

    public function reports(): string
    {
        return $this->renderPage('official/reports', 'official/reports');
    }

    public function changePassword(): string
    {
        return $this->renderPage('official/change-password', 'official/guard');
    }

    public function settings(): string
    {
        return $this->renderPage('official/settings', 'official/guard');
    }

    public function fallback(string $slug): string
    {
        $slug = strtolower($slug);
        if (! preg_match('/^[a-z0-9-]+$/', $slug) || ! is_file(APPPATH . 'Views/official/' . $slug . '.php')) {
            return $this->notFound();
        }

        $controller = is_file(APP_BACKEND . '/controllers/official/' . $slug . '.php')
            ? 'official/' . $slug
            : null;

        return $this->renderPage('official/' . $slug, $controller);
    }
}
