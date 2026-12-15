<?php

use CodeIgniter\Router\RouteCollection;

/** @var RouteCollection $routes */
$routes->get('/', 'AuthController::index');
$routes->get('login', 'AuthController::login');
$routes->get('signup', 'AuthController::signup');
$routes->get('terms-of-service', 'AuthController::termsOfService');
$routes->get('reset-password', 'AuthController::resetPassword');

$routes->get('onboarding', 'OnboardingController::index');
$routes->match(['GET', 'POST'], 'onboarding/name', 'OnboardingController::name');
$routes->match(['GET', 'POST'], 'onboarding/household', 'OnboardingController::household');
$routes->match(['GET', 'POST'], 'onboarding/details', 'OnboardingController::details');
$routes->match(['GET', 'POST'], 'onboarding/review', 'OnboardingController::review');
$routes->get('onboarding/complete', 'OnboardingController::complete');
$routes->post('onboarding/logout', 'OnboardingController::logout');

$routes->get('dashboard', 'ResidentController::dashboard');
$routes->get('documents', 'ResidentController::documents');
$routes->get('track', 'ResidentController::track');
$routes->get('announcements', 'ResidentController::announcements');
$routes->get('projects', 'ResidentController::projects');
$routes->get('blotter', 'ResidentController::blotter');
$routes->get('blotter-report', 'ResidentController::blotterReport');
$routes->get('settings', 'ResidentController::settings');

$routes->get('admin', 'AdminController::index');
$routes->get('admin/dashboard', 'AdminController::dashboard');
$routes->get('admin/residents', 'AdminController::residents');
$routes->get('admin/attendance', 'AdminController::attendance');
$routes->get('admin/budget', 'AdminController::budget');
$routes->get('admin/reports', 'AdminController::reports');
$routes->get('admin/projects', 'AdminController::projects');
$routes->get('admin/settings', 'AdminController::settings');
$routes->get('admin/change-password', 'AdminController::changePassword');
$routes->get('admin/add-official-account', 'AdminController::addOfficialAccount');
$routes->get('admin/official-accounts', 'AdminController::officialAccounts');

$routes->get('official/dashboard', 'OfficialController::dashboard');
$routes->get('official/residents', 'OfficialController::residents');
$routes->post('official/residents', 'OfficialController::residents');
$routes->get('official/document-requests', 'OfficialController::documentRequests');
$routes->post('official/document-requests', 'OfficialController::documentRequests');
$routes->get('official/document-fees', 'OfficialController::documentFees');
$routes->get('official/blotter', 'OfficialController::blotter');
$routes->post('official/blotter', 'OfficialController::blotter');
$routes->get('official/announcements', 'OfficialController::announcements');
$routes->get('official/payments', 'OfficialController::payments');
$routes->get('official/projects', 'OfficialController::projects');
$routes->get('official/budget', 'OfficialController::budget');
$routes->get('official/reports', 'OfficialController::reports');
$routes->post('official/reports', 'OfficialController::reports');
$routes->get('official/change-password', 'OfficialController::changePassword');
$routes->get('official/settings', 'OfficialController::settings');
$routes->get('official/(:segment)', 'OfficialController::fallback/$1');

$routes->get('attendance', 'AttendanceController::index');
$routes->get('attendance/login', 'AttendanceController::login');

$routes->add('api/(:any)', 'ApiController::handle/$1');

$routes->set404Override('App\Controllers\PageNotFound::index');
