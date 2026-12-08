<?php

namespace App\Controllers;

class AttendanceController extends LegacyController
{
    public function index(): string
    {
        return $this->renderPage('attendance/index', 'attendance/guard');
    }

    public function login(): string
    {
        return $this->renderPage('attendance/login', 'attendance/page');
    }
}
