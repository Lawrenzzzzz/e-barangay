<?php

declare(strict_types=1);

namespace App\Models;

use DateTime;
use DateTimeImmutable;
use InvalidArgumentException;
use PDO;
use PDOException;
use RuntimeException;
use Throwable;
use PHPMailer\PHPMailer\Exception as MailException;
use PHPMailer\PHPMailer\PHPMailer;
use PHPMailer\PHPMailer\SMTP as SMTPClient;

class DashboardModel extends BaseModel
{
public function admin_dashboard_money_label(float $amount): string
{
    return '₱' . number_format($amount, 0);
}

public function admin_dashboard_relative_time(?string $datetime): string
{
    if ($datetime === null || trim($datetime) === '') {
        return 'Never';
    }

    $timestamp = strtotime($datetime);
    if ($timestamp === false) {
        return 'Never';
    }

    $elapsed = time() - $timestamp;
    if ($elapsed < 60) {
        return 'Just now';
    }
    if ($elapsed < 3600) {
        $minutes = (int) floor($elapsed / 60);
        return $minutes . ' min' . ($minutes === 1 ? '' : 's') . ' ago';
    }
    if ($elapsed < 86400) {
        $hours = (int) floor($elapsed / 3600);
        return $hours . ' hr' . ($hours === 1 ? '' : 's') . ' ago';
    }
    if ($elapsed < 604800) {
        $days = (int) floor($elapsed / 86400);
        return $days . ' day' . ($days === 1 ? '' : 's') . ' ago';
    }

    return date('M j, Y', $timestamp);
}

public function admin_recent_official_logins(int $limit = 8): array
{
    $limit = max(1, min($limit, 25));

    $statement = db()->prepare(
        "SELECT
            u.id AS user_id,
            u.email,
            u.full_name AS account_name,
            u.last_login_at,
            r.name AS role_name,
            r.code AS role_code,
            res.full_name AS resident_name,
            oa.requested_position,
            oa.employee_number
          FROM users u
          JOIN roles r ON r.id = u.role_id
          LEFT JOIN (
              SELECT user_id, MIN(id) AS id FROM residents GROUP BY user_id
          ) first_res ON first_res.user_id = u.id
          LEFT JOIN residents res ON res.id = first_res.id
          LEFT JOIN official_applications oa ON oa.id = (
             SELECT MAX(latest.id) FROM official_applications latest WHERE latest.user_id = u.id
         )
         WHERE u.account_type = 'official'
           AND u.deleted_at IS NULL
           AND u.last_login_at IS NOT NULL
         ORDER BY u.last_login_at DESC
         LIMIT {$limit}"
    );
    $statement->execute();

    $logins = array_map(static function (array $row): array {
        $name = trim((string) ($row['account_name'] ?? ''));
        if ($name === '') {
            $name = trim((string) ($row['resident_name'] ?? ''));
        }
        if ($name === '') {
            $name = (string) $row['email'];
        }

        $position = trim((string) ($row['requested_position'] ?? ''));
        if ($position === '') {
            $position = trim((string) ($row['role_name'] ?? '')) ?: 'Barangay Official';
        }

        $lastLoginAt = (string) $row['last_login_at'];
        $lastLoginTimestamp = strtotime($lastLoginAt);

        return [
            'user_id' => (int) $row['user_id'],
            'name' => $name,
            'email' => (string) $row['email'],
            'position' => $position,
            'role_code' => (string) ($row['role_code'] ?? ''),
            'employee_number' => (string) ($row['employee_number'] ?? ''),
            'last_login_at' => $lastLoginAt,
            'last_login_label' => $lastLoginTimestamp !== false ? date('M j, Y g:i A', $lastLoginTimestamp) : '',
            'last_login_relative' => admin_dashboard_relative_time($lastLoginAt),
        ];
    }, $statement->fetchAll());

    $seenNames = [];
    $uniqueLogins = [];
    foreach ($logins as $login) {
        $nameKey = mb_strtolower(trim($login['name']));
        if ($nameKey !== '' && isset($seenNames[$nameKey])) {
            continue;
        }
        if ($nameKey !== '') {
            $seenNames[$nameKey] = true;
        }
        $uniqueLogins[] = $login;
        if (count($uniqueLogins) >= $limit) {
            break;
        }
    }

    return $uniqueLogins;
}

public function admin_dashboard_data(): array
{
    $year = (int) date('Y');
    $budget = get_budget($year);
    $residents = official_resident_demographics();
    $populationTrend = official_resident_population_trend();
    $documents = official_document_request_stats();
    $blotter = official_blotter_stats();
    $payments = official_payment_stats();
    $projects = list_projects();
    $announcements = list_announcements();
    $recentOfficialLogins = admin_recent_official_logins();

    $totalBudget = (float) $budget['total_budget'];
    $disbursed = (float) $budget['disbursed_total'];
    $remaining = max($totalBudget - $disbursed, 0.0);
    $utilization = $totalBudget > 0 ? round(($disbursed / $totalBudget) * 100, 1) : 0.0;

    $sectors = [];
    foreach (budget_sectors() as $sector) {
        $allocated = (float) ($budget['allocations'][$sector] ?? 0);
        $sectorDisbursed = (float) ($budget['disbursed_allocations'][$sector] ?? 0);
        $sectors[] = [
            'name' => $sector,
            'allocated' => $allocated,
            'disbursed' => $sectorDisbursed,
            'remaining' => max($allocated - $sectorDisbursed, 0.0),
            'utilization' => $allocated > 0 ? round(($sectorDisbursed / $allocated) * 100, 1) : 0.0,
        ];
    }

    $projectStats = [
        'total' => 0,
        'planned' => 0,
        'ongoing' => 0,
        'completed' => 0,
        'budget_total' => 0.0,
        'completed_budget' => 0.0,
    ];
    foreach ($projects as $project) {
        $projectStats['total']++;
        $projectStats['budget_total'] += (float) $project['budget'];
        $status = (string) $project['status'];
        if (isset($projectStats[$status])) {
            $projectStats[$status]++;
        }
        if ($status === 'completed') {
            $projectStats['completed_budget'] += (float) $project['budget'];
        }
    }
    $projectStats['completion_rate'] = $projectStats['total'] > 0
        ? round(($projectStats['completed'] / $projectStats['total']) * 100, 1)
        : 0.0;

    $blotter['resolved_rate'] = $blotter['total'] > 0
        ? round(($blotter['resolved'] / $blotter['total']) * 100, 1)
        : 0.0;

    return [
        'generated_at' => date(DATE_ATOM),
        'generated_timestamp' => time(),
        'generated_label' => date('M j, Y g:i:s A'),
        'budget' => [
            'year' => $year,
            'total' => $totalBudget,
            'total_label' => admin_dashboard_money_label($totalBudget),
            'allocated' => (float) $budget['allocated'],
            'allocated_label' => admin_dashboard_money_label((float) $budget['allocated']),
            'disbursed' => $disbursed,
            'disbursed_label' => admin_dashboard_money_label($disbursed),
            'remaining' => $remaining,
            'remaining_label' => admin_dashboard_money_label($remaining),
            'utilization' => $utilization,
            'sectors' => $sectors,
        ],
        'residents' => $residents,
        'population_trend' => $populationTrend,
        'documents' => $documents,
        'blotter' => $blotter,
        'payments' => $payments,
        'projects' => $projectStats,
        'announcements' => [
            'total' => count($announcements),
            'latest_title' => $announcements[0]['title'] ?? '',
            'latest_at' => $announcements[0]['created_at'] ?? null,
        ],
        'recent_official_logins' => $recentOfficialLogins,
    ];
}

public function admin_dashboard_sample_years(array $recentOfficialLogins = []): array
{
    try {
        $rows = db()->query('SELECT * FROM dashboard_year_stats ORDER BY fiscal_year ASC')->fetchAll();

        if ($rows === []) {
            return [];
        }

        $sectorRows = db()->query('SELECT fiscal_year, sector, allocated, disbursed FROM dashboard_year_sectors ORDER BY fiscal_year ASC, sort_order ASC, id ASC')->fetchAll();
        $sectorsByYear = [];

        foreach ($sectorRows as $sector) {
            $sectorsByYear[(int) $sector['fiscal_year']][] = [
                'name' => (string) $sector['sector'],
                'allocated' => (float) $sector['allocated'],
                'disbursed' => (float) $sector['disbursed'],
            ];
        }

        $years = [];
        $currentYear = (int) date('Y');

        foreach ($rows as $row) {
            $year = (int) $row['fiscal_year'];
            if ($year >= $currentYear) {
                continue;
            }
            $labels = json_decode((string) $row['population_labels'], true);
            $values = json_decode((string) $row['population_data'], true);
            $total = (float) $row['total_budget'];
            $disbursed = (float) $row['disbursed'];

            $years[$year] = [
                'budget' => [
                    'year' => $year,
                    'total' => $total,
                    'total_label' => admin_dashboard_money_label($total),
                    'disbursed' => $disbursed,
                    'disbursed_label' => admin_dashboard_money_label($disbursed),
                    'utilization' => (float) $row['utilization'],
                    'sectors' => $sectorsByYear[$year] ?? [],
                ],
                'residents' => [
                    'total' => (int) $row['residents_total'],
                    'new_this_month' => (int) $row['new_this_month'],
                    'voters' => (int) $row['voters'],
                    'voter_pct' => (float) $row['voter_pct'],
                    'male' => (int) $row['male'],
                    'female' => (int) $row['female'],
                    'male_pct' => (float) $row['male_pct'],
                    'female_pct' => (float) $row['female_pct'],
                    'age_0_17' => (int) $row['age_0_17'],
                    'age_18_34' => (int) $row['age_18_34'],
                    'age_35_59' => (int) $row['age_35_59'],
                    'age_60_plus' => (int) $row['age_60_plus'],
                ],
                'blotter' => [
                    'total' => (int) $row['blotter_total'],
                    'resolved' => (int) $row['blotter_resolved'],
                    'resolved_rate' => (float) $row['blotter_resolved_rate'],
                ],
                'population_trend' => [
                    'labels' => is_array($labels) ? array_map('strval', $labels) : [],
                    'data' => is_array($values) ? array_map('floatval', $values) : [],
                ],
                'recent_official_logins' => $recentOfficialLogins,
            ];
        }

        return $years;
    } catch (Throwable $exception) {
        log_line('app.log', $exception->getMessage() . ' @ ' . $exception->getFile() . ':' . $exception->getLine());
        return [];
    }
}

public function public_landing_resident_stats(): array
{
    try {
        $years = admin_dashboard_sample_years();
        $year  = (int) date('Y');
        $residents = $years[$year]['residents'] ?? null;

        if ($residents === null && $years !== []) {
            $latestYear = max(array_map('intval', array_keys($years)));
            $residents  = $years[$latestYear]['residents'] ?? null;
        }

        if ($residents !== null) {
            return [
                'total'  => (int) ($residents['total'] ?? 0),
                'voters' => (int) ($residents['voters'] ?? 0),
            ];
        }

        $stats = official_resident_demographics();

        return [
            'total'  => (int) ($stats['total'] ?? 0),
            'voters' => (int) ($stats['voters'] ?? 0),
        ];
    } catch (Throwable $exception) {
        log_message('error', 'public_landing_resident_stats failed: {message}', ['message' => $exception->getMessage()]);
        return ['total' => 0, 'voters' => 0];
    }
}
}
