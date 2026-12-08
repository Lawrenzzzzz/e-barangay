<?php

namespace App\Controllers;

class AdminController extends LegacyController
{
    public function index(): string
    {
        return $this->renderPage('admin/index', 'admin/guard');
    }

    public function dashboard(): string
    {
        return $this->renderPage('admin/dashboard', 'admin/dashboard');
    }

    public function residents(): string
    {
        return $this->renderPage('admin/residents', 'admin/residents');
    }

    public function attendance(): string
    {
        return $this->renderPage('admin/attendance', 'admin/attendance');
    }

    public function budget(): string
    {
        return $this->renderPage('admin/budget', 'admin/budget');
    }

    public function reports(): string
    {
        return $this->renderPage('admin/reports', 'admin/reports');
    }

    public function projects(): string
    {
        return $this->renderPage('admin/projects', 'admin/guard');
    }

    public function settings(): string
    {
        return $this->renderPage('admin/settings', 'admin/settings');
    }

    public function changePassword(): string
    {
        return $this->renderPage('admin/change-password', 'admin/change-password');
    }

    public function addOfficialAccount(): string
    {
        return $this->renderPage('admin/add-official-account', 'admin/add-official-account');
    }

    public function officialAccounts(): string
    {
        return $this->renderPage('admin/official-accounts', 'admin/official-accounts');
    }
}
