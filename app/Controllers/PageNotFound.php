<?php

namespace App\Controllers;

class PageNotFound extends LegacyController
{
    public function index(): string
    {
        return $this->notFound();
    }
}
