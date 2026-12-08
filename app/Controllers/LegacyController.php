<?php

namespace App\Controllers;

use CodeIgniter\HTTP\RequestInterface;
use CodeIgniter\HTTP\ResponseInterface;
use Psr\Log\LoggerInterface;

abstract class LegacyController extends BaseController
{
    public function initController(RequestInterface $request, ResponseInterface $response, LoggerInterface $logger)
    {
        parent::initController($request, $response, $logger);

        require_once APPPATH . 'Libraries/Legacy/backend/bootstrap.php';
    }

    protected function renderPage(string $view, ?string $legacyController = null): string
    {
        if ($legacyController !== null && is_file(APP_BACKEND . '/controllers/' . $legacyController . '.php')) {
            require_once APP_BACKEND . '/controllers/' . $legacyController . '.php';
        }

        $__legacyViewData = [];
        foreach (get_defined_vars() as $__key => $__value) {
            if (in_array($__key, ['view', 'legacyController', '__legacyViewData', 'this'], true)) {
                continue;
            }
            $__legacyViewData[$__key] = $__value;
        }

        return view($view, $__legacyViewData);
    }

    public function notFound(): string
    {
        return view('errors/legacy-404');
    }
}
