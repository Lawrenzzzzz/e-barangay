<?php

namespace App\Controllers;

class AuthController extends LegacyController
{
    public function index(): string
    {
        return $this->renderPage('auth/index', 'auth/index');
    }

    public function login(): string
    {
        return $this->renderPage('auth/login', 'auth/page');
    }

    public function signup(): string
    {
        return $this->renderPage('auth/signup', 'auth/page');
    }

    public function resetPassword(): string
    {
        return $this->renderPage('auth/reset-password', 'auth/page');
    }
}
