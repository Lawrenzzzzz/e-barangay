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

class ResidentModel extends BaseModel
{
private static ?bool $residentTypeColumnExists = null;

public function resident_initial(string $name, string $fallback = 'R'): string
{
    $parts = preg_split('/\s+/', trim($name)) ?: [];
    foreach ($parts as $part) {
        if ($part !== '') {
            return strtoupper(substr($part, 0, 1));
        }
    }

    return $fallback;
}

public function official_resident_details(array $row): array
{
    $email = (string) ($row['email'] ?? '');
    if (preg_match('/^member-[a-f0-9]{24}@ebarangay\.local$/', $email) === 1) {
        $email = '';
    }

    return [
        'id' => (int) $row['id'],
        'resident_code' => (string) $row['resident_code'],
        'full_name' => (string) $row['full_name'],
        'initial' => resident_initial((string) $row['full_name']),
        'user_id' => (int) $row['user_id'],
        'email' => $email,
        'phone' => (string) ($row['phone'] ?? ''),
        'role_code' => (string) ($row['role_code'] ?? ''),
        'address_line' => (string) $row['address_line'],
        'household_number' => $row['household_number'] !== null ? (string) $row['household_number'] : null,
        'resident_type' => isset($row['resident_type']) && $row['resident_type'] !== null
            ? (string) $row['resident_type']
            : null,
        'created_at' => (string) $row['created_at'],
    ];
}

public function list_official_residents(?string $search = null, int $limit = 200): array
{
    $limit = max(1, min($limit, 500));
    $residentTypeColumn = $this->resident_type_column_exists();
    $residentTypeSelect = $residentTypeColumn ? 'r.resident_type' : 'NULL AS resident_type';
    $sql = "SELECT r.id, r.user_id, r.resident_code, r.full_name, r.household_number, {$residentTypeSelect}, r.address_line, r.created_at, u.email, u.phone, ro.code AS role_code
            FROM residents r
            JOIN users u ON u.id = r.user_id
            JOIN roles ro ON ro.id = u.role_id
            WHERE u.deleted_at IS NULL";
    $params = [];

    $search = trim((string) $search);
    if ($search !== '') {
        $sql .= " AND (
            r.full_name LIKE ? OR
            r.resident_code LIKE ? OR
            r.address_line LIKE ? OR
            r.household_number LIKE ? OR
            u.email LIKE ? OR
            u.phone LIKE ?
        )";
        $like = '%' . $search . '%';
        array_push($params, $like, $like, $like, $like, $like, $like);
    }

    $sql .= " ORDER BY r.created_at DESC, r.id DESC LIMIT " . $limit;

    $statement = db()->prepare($sql);
    $statement->execute($params);

    return array_map('official_resident_details', $statement->fetchAll());
}

public function list_residents_for_report(): array
{
    $statement = db()->query(
        "SELECT r.resident_code, r.first_name, r.middle_name, r.last_name, r.suffix,
                r.address_line, r.birth_date, r.sex, r.civil_status
         FROM residents r
         JOIN users u ON u.id = r.user_id
         WHERE u.deleted_at IS NULL
         ORDER BY r.last_name ASC, r.first_name ASC, r.middle_name ASC, r.id ASC"
    );

    $rows = [];
    foreach ($statement->fetchAll() as $row) {
        $rows[] = [
            'resident_code' => (string) $row['resident_code'],
            'first_name' => (string) ($row['first_name'] ?? ''),
            'middle_name' => (string) ($row['middle_name'] ?? ''),
            'last_name' => (string) ($row['last_name'] ?? ''),
            'suffix' => (string) ($row['suffix'] ?? ''),
            'address_line' => (string) ($row['address_line'] ?? ''),
            'birth_date' => $row['birth_date'] !== null ? (string) $row['birth_date'] : '',
            'sex' => (string) ($row['sex'] ?? ''),
            'civil_status' => (string) ($row['civil_status'] ?? ''),
        ];
    }

    return $rows;
}

public function list_residents_for_blotter(int $excludeUserId = 0, int $limit = 500): array
{
    $limit = max(1, min($limit, 500));
    $statement = db()->prepare(
        "SELECT r.id AS resident_id, r.user_id, r.resident_code, r.full_name
         FROM residents r
         JOIN (SELECT user_id, MIN(id) AS resident_id FROM residents GROUP BY user_id) first_resident
           ON first_resident.user_id = r.user_id AND first_resident.resident_id = r.id
         JOIN users u ON u.id = r.user_id
         JOIN roles ro ON ro.id = u.role_id
         WHERE u.deleted_at IS NULL
           AND u.status = 'active'
           AND ro.code = 'resident'
           AND r.full_name IS NOT NULL
           AND r.full_name <> ''
           AND (? = 0 OR r.user_id <> ?)
         ORDER BY r.full_name ASC, r.id ASC
         LIMIT " . $limit
    );
    $statement->execute([$excludeUserId, $excludeUserId]);

    $rows = [];
    foreach ($statement->fetchAll() as $row) {
        $rows[] = [
            'resident_id' => (int) $row['resident_id'],
            'user_id' => (int) $row['user_id'],
            'resident_code' => (string) $row['resident_code'],
            'full_name' => trim((string) $row['full_name']),
        ];
    }

    return $rows;
}

public function official_barangay_chairman_name(string $fallback = ''): string
{
    $profile = barangay_profile_record();
    if (trim($profile['chairman']) !== '') {
        return $profile['chairman'];
    }

    $statement = db()->query(
        "SELECT full_name
         FROM " . user_accounts_source() . " v
         WHERE role_code IN ('captain', 'admin')
           AND full_name IS NOT NULL
           AND full_name <> ''
         ORDER BY FIELD(role_code, 'captain', 'admin'), user_id ASC
         LIMIT 1"
    );
    $name = $statement->fetchColumn();

    return $name !== false && trim((string) $name) !== '' ? (string) $name : $fallback;
}

public function resident_archive_retention_days(): int
{
    return 30;
}

public function delete_official_resident(int $residentId, int $officialUserId): array
{
    if ($residentId < 1 || $officialUserId < 1) {
        return ['ok' => false, 'message' => 'Invalid resident or official account.'];
    }

    $statement = db()->prepare(
        "SELECT r.id, r.full_name, r.user_id, ro.code AS role_code
         FROM residents r
         JOIN users u ON u.id = r.user_id
         JOIN roles ro ON ro.id = u.role_id
         WHERE r.id = ? AND u.deleted_at IS NULL
         LIMIT 1"
    );
    $statement->execute([$residentId]);
    $resident = $statement->fetch();

    if ($resident === false) {
        return ['ok' => false, 'message' => 'Resident record was not found.'];
    }

    if ((int) $resident['user_id'] === $officialUserId) {
        return ['ok' => false, 'message' => 'You cannot remove your own resident record.'];
    }

    if ($resident['role_code'] !== 'resident') {
        return ['ok' => false, 'message' => 'Only resident accounts can be removed from this list.'];
    }

    $update = db()->prepare(
        "UPDATE users SET status = 'deactivated', deleted_at = NOW()
         WHERE id = ? AND deleted_at IS NULL"
    );
    $update->execute([(int) $resident['user_id']]);

    if ($update->rowCount() === 0) {
        return ['ok' => false, 'message' => 'This resident has already been removed.'];
    }

    return [
        'ok' => true,
        'message' => $resident['full_name'] . ' was moved to the archive and can be restored within '
            . resident_archive_retention_days() . ' days.',
    ];
}

public function official_archived_resident_details(array $row): array
{
    $fullName = (string) $row['full_name'];
    $email = (string) ($row['email'] ?? '');
    if (preg_match('/^member-[a-f0-9]{24}@ebarangay\.local$/', $email) === 1) {
        $email = '';
    }

    return [
        'id' => (int) $row['id'],
        'resident_code' => (string) $row['resident_code'],
        'full_name' => $fullName,
        'initial' => resident_initial($fullName),
        'email' => $email,
        'phone' => (string) ($row['phone'] ?? ''),
        'deleted_at' => (string) $row['deleted_at'],
        'days_remaining' => max(0, (int) ($row['days_remaining'] ?? 0)),
    ];
}

public function list_archived_official_residents(?string $search = null, int $limit = 200): array
{
    $limit = max(1, min($limit, 500));
    $retentionDays = resident_archive_retention_days();
    $sql = "SELECT r.id, r.resident_code, r.full_name, r.address_line, u.email, u.phone, u.deleted_at,
                   GREATEST(DATEDIFF(DATE_ADD(u.deleted_at, INTERVAL {$retentionDays} DAY), NOW()), 0) AS days_remaining
            FROM residents r
            JOIN users u ON u.id = r.user_id
            JOIN roles ro ON ro.id = u.role_id
            WHERE u.deleted_at IS NOT NULL AND ro.code = 'resident'";
    $params = [];

    $search = trim((string) $search);
    if ($search !== '') {
        $sql .= " AND (
            r.full_name LIKE ? OR
            r.resident_code LIKE ? OR
            r.address_line LIKE ? OR
            u.email LIKE ? OR
            u.phone LIKE ?
        )";
        $like = '%' . $search . '%';
        array_push($params, $like, $like, $like, $like, $like);
    }

    $sql .= " ORDER BY u.deleted_at DESC, r.id DESC LIMIT " . $limit;

    $statement = db()->prepare($sql);
    $statement->execute($params);

    return array_map('official_archived_resident_details', $statement->fetchAll());
}

public function restore_official_resident(int $residentId): array
{
    if ($residentId < 1) {
        return ['ok' => false, 'message' => 'Invalid archived resident.'];
    }

    $cutoff = (new DateTimeImmutable('-' . resident_archive_retention_days() . ' days'))->format('Y-m-d H:i:s');
    $statement = db()->prepare(
        "SELECT r.id, r.full_name, r.user_id
         FROM residents r
         JOIN users u ON u.id = r.user_id
         JOIN roles ro ON ro.id = u.role_id
         WHERE r.id = ? AND u.deleted_at IS NOT NULL AND u.deleted_at > ? AND ro.code = 'resident'
         LIMIT 1"
    );
    $statement->execute([$residentId, $cutoff]);
    $resident = $statement->fetch();

    if ($resident === false) {
        return ['ok' => false, 'message' => 'This archived resident was not found or has already expired.'];
    }

    $update = db()->prepare(
        "UPDATE users SET status = 'active', deleted_at = NULL
         WHERE id = ? AND deleted_at IS NOT NULL"
    );
    $update->execute([(int) $resident['user_id']]);

    if ($update->rowCount() === 0) {
        return ['ok' => false, 'message' => 'This resident is no longer archived.'];
    }

    return ['ok' => true, 'message' => $resident['full_name'] . ' has been restored from the archive.'];
}

public function purge_expired_archived_residents(): int
{
    $cutoff = (new DateTimeImmutable('-' . resident_archive_retention_days() . ' days'))->format('Y-m-d H:i:s');
    $statement = db()->prepare(
        "SELECT r.id AS resident_id, r.full_name, u.id AS user_id
         FROM residents r
         JOIN users u ON u.id = r.user_id
         JOIN roles ro ON ro.id = u.role_id
         WHERE u.deleted_at IS NOT NULL AND u.deleted_at <= ? AND ro.code = 'resident'"
    );
    $statement->execute([$cutoff]);
    $expired = $statement->fetchAll();

    if ($expired === []) {
        return 0;
    }

    $pdo = db();
    $pdo->beginTransaction();

    try {
        $deleteResident = $pdo->prepare('DELETE FROM residents WHERE id = ? AND user_id = ?');
        $deleteTokens = $pdo->prepare('DELETE FROM auth_tokens WHERE user_id = ?');
        $deleteUser = $pdo->prepare('DELETE FROM users WHERE id = ? AND deleted_at IS NOT NULL AND deleted_at <= ?');

        foreach ($expired as $resident) {
            $residentId = (int) $resident['resident_id'];
            $userId = (int) $resident['user_id'];

            $deleteResident->execute([$residentId, $userId]);
            $deleteTokens->execute([$userId]);
            $deleteUser->execute([$userId, $cutoff]);
        }

        $pdo->commit();

        return count($expired);
    } catch (Throwable $exception) {
        if ($pdo->inTransaction()) {
            $pdo->rollBack();
        }
        throw $exception;
    }
}

public function resident_code_for_user(int $userId): string
{
    return 'BSG-' . str_pad((string) $userId, 5, '0', STR_PAD_LEFT);
}

public function next_resident_code_preview(): string
{
    $statement = db()->query(
        "SELECT AUTO_INCREMENT FROM information_schema.TABLES
         WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'users' LIMIT 1"
    );
    $nextId = (int) ($statement->fetchColumn() ?: 1);

    return resident_code_for_user(max(1, $nextId));
}

public function next_household_number(): string
{
    $max = 0;
    $statement = db()->query("SELECT household_number FROM residents WHERE household_number LIKE 'HH-%'");
    foreach ($statement->fetchAll(PDO::FETCH_COLUMN) as $value) {
        $suffix = substr((string) $value, 3);
        if ($suffix !== '' && ctype_digit($suffix)) {
            $max = max($max, (int) $suffix);
        }
    }

    return 'HH-' . str_pad((string) ($max + 1), 5, '0', STR_PAD_LEFT);
}

public function household_parent(string $householdNumber): ?array
{
    $householdNumber = trim($householdNumber);
    if ($householdNumber === '') {
        return null;
    }

    $residentTypeColumn = $this->resident_type_column_exists();
    $residentTypeSelect = $residentTypeColumn ? 'r.resident_type' : 'NULL AS resident_type';
    $parentOrder = $residentTypeColumn
        ? "CASE WHEN r.resident_type = 'parent' THEN 0 ELSE 1 END, "
        : '';

    $statement = db()->prepare(
        "SELECT r.id, r.user_id, r.resident_code, r.full_name, r.household_number,
                {$residentTypeSelect}, r.address_line, r.created_at, u.email, u.phone
         FROM residents r
         JOIN users u ON u.id = r.user_id
         WHERE r.household_number = ? AND u.deleted_at IS NULL
         ORDER BY {$parentOrder}r.created_at ASC, r.id ASC
         LIMIT 1"
    );
    $statement->execute([$householdNumber]);
    $row = $statement->fetch();

    if ($row === false) {
        return null;
    }

    $parent = $this->official_resident_details($row);

    $count = db()->prepare(
        "SELECT COUNT(*)
         FROM residents r
         JOIN users u ON u.id = r.user_id
         WHERE r.household_number = ? AND u.deleted_at IS NULL"
    );
    $count->execute([$householdNumber]);
    $parent['member_count'] = (int) $count->fetchColumn();

    return $parent;
}

public function resolve_household_link(string $householdNumber, string $parentName, int $excludeUserId = 0): array
{
    $householdNumber = trim($householdNumber);
    $parentName = trim($parentName);

    if ($householdNumber === '' && $parentName === '') {
        return ['ok' => true, 'parent' => null];
    }

    if ($householdNumber !== '') {
        if (strlen($householdNumber) > 40) {
            return ['ok' => false, 'status' => 422, 'error' => 'Household number is too long.'];
        }

        $parent = $this->household_parent($householdNumber);
        if ($parent === null) {
            return [
                'ok' => false,
                'status' => 422,
                'error' => 'No registered parent was found for household number ' . $householdNumber . '.',
            ];
        }

        return ['ok' => true, 'parent' => $parent];
    }

    if (mb_strlen($parentName) > 150) {
        return ['ok' => false, 'status' => 422, 'error' => 'Enter a valid parent name.'];
    }

    return $this->find_household_parent_by_name($parentName, $excludeUserId);
}

public function find_household_parent_by_name(string $parentName, int $excludeUserId = 0): array
{
    $name = trim(preg_replace('/\s+/', ' ', $parentName) ?? $parentName);
    if ($name === '') {
        return ['ok' => false, 'status' => 422, 'error' => "Enter your parent's name."];
    }

    $residentTypeColumn = $this->resident_type_column_exists();
    $residentTypeSelect = $residentTypeColumn ? 'r.resident_type' : 'NULL AS resident_type';
    $parentOrder = $residentTypeColumn
        ? "CASE WHEN r.resident_type = 'parent' THEN 0 ELSE 1 END, "
        : '';
    $typeFilter = $residentTypeColumn
        ? " AND (r.resident_type = 'parent' OR r.resident_type IS NULL) "
        : '';

    $params = [];
    $excludeSql = '';
    if ($excludeUserId > 0) {
        $excludeSql = ' AND r.user_id <> ? ';
        $params[] = $excludeUserId;
    }

    $like = '%' . $name . '%';
    array_push($params, $like, $like);

    $statement = db()->prepare(
        "SELECT r.id, r.user_id, r.resident_code, r.full_name, r.household_number,
                {$residentTypeSelect}, r.address_line, r.created_at, u.email, u.phone
         FROM residents r
         JOIN users u ON u.id = r.user_id
         WHERE u.deleted_at IS NULL
           AND r.household_number IS NOT NULL
           AND TRIM(r.household_number) <> ''
           {$excludeSql}
           {$typeFilter}
           AND (
               LOWER(r.full_name) LIKE LOWER(?)
               OR LOWER(CONCAT_WS(' ', r.first_name, r.last_name)) LIKE LOWER(?)
           )
         ORDER BY {$parentOrder}r.created_at ASC, r.id ASC
         LIMIT 10"
    );
    $statement->execute($params);
    $rows = $statement->fetchAll();

    if ($rows === []) {
        return [
            'ok' => false,
            'status' => 422,
            'error' => 'No registered parent was found with that name.',
        ];
    }

    $normalizeName = static function (array $row): string {
        $fullName = preg_replace('/\s+/', ' ', trim((string) ($row['full_name'] ?? ''))) ?? '';
        return mb_strtolower($fullName);
    };
    $needle = mb_strtolower($name);
    $exactMatches = array_values(array_filter(
        $rows,
        static fn (array $row): bool => $normalizeName($row) === $needle
    ));
    $matches = $exactMatches !== [] ? $exactMatches : $rows;

    if (count($matches) > 1) {
        return [
            'ok' => false,
            'status' => 422,
            'error' => 'Multiple residents match that parent name. Enter the household number instead.',
        ];
    }

    $householdNumber = trim((string) ($matches[0]['household_number'] ?? ''));
    $parent = $this->household_parent($householdNumber);
    if ($parent === null) {
        return [
            'ok' => false,
            'status' => 422,
            'error' => 'No registered parent was found with that name.',
        ];
    }

    return ['ok' => true, 'parent' => $parent];
}

public function resident_type_column_exists(): bool
{
    if (self::$residentTypeColumnExists !== null) {
        return self::$residentTypeColumnExists;
    }

    try {
        $statement = db()->query(
            "SELECT COUNT(*) FROM information_schema.COLUMNS
             WHERE TABLE_SCHEMA = DATABASE()
               AND TABLE_NAME = 'residents'
               AND COLUMN_NAME = 'resident_type'"
        );
        self::$residentTypeColumnExists = (int) $statement->fetchColumn() > 0;
    } catch (Throwable $exception) {
        self::$residentTypeColumnExists = false;
    }

    return self::$residentTypeColumnExists;
}

public function create_official_resident(array $input): array
{
    $firstName = trim((string) ($input['first_name'] ?? ''));
    $middleName = trim((string) ($input['middle_name'] ?? ''));
    $lastName = trim((string) ($input['last_name'] ?? ''));
    $suffix = trim((string) ($input['suffix'] ?? ''));
    $birthDate = trim((string) ($input['birth_date'] ?? ''));
    $sex = strtolower(trim((string) ($input['sex'] ?? '')));
    $civilStatus = strtolower(trim((string) ($input['civil_status'] ?? '')));
    $email = strtolower(trim((string) ($input['email'] ?? '')));
    $emailProvided = $email !== '';
    $phoneRaw = trim((string) ($input['phone'] ?? ''));
    $phone = $phoneRaw === '' ? null : normalize_phone($phoneRaw);
    $householdNumber = trim((string) ($input['household_number'] ?? ''));
    $addressLine = trim((string) ($input['address_line'] ?? ''));
    $parentResident = null;
    $residentType = null;

    $namePattern = "/^[\p{L}\s.'-]+$/u";

    if ($firstName === '' || mb_strlen($firstName) > 80 || !preg_match($namePattern, $firstName)) {
        return ['ok' => false, 'status' => 422, 'error' => 'Enter a valid first name.'];
    }
    if ($lastName === '' || mb_strlen($lastName) > 80 || !preg_match($namePattern, $lastName)) {
        return ['ok' => false, 'status' => 422, 'error' => 'Enter a valid last name.'];
    }
    if ($middleName !== '' && (mb_strlen($middleName) > 80 || !preg_match($namePattern, $middleName))) {
        return ['ok' => false, 'status' => 422, 'error' => 'Enter a valid middle name.'];
    }
    if ($suffix !== '' && (mb_strlen($suffix) > 20 || !preg_match("/^[\p{L}.'-]+$/u", $suffix))) {
        return ['ok' => false, 'status' => 422, 'error' => 'Enter a valid suffix.'];
    }

    $date = DateTimeImmutable::createFromFormat('!Y-m-d', $birthDate);
    if ($date === false || $date->format('Y-m-d') !== $birthDate) {
        return ['ok' => false, 'status' => 422, 'error' => 'Enter a valid birth date.'];
    }
    $today = new DateTimeImmutable('today');
    if ($date > $today) {
        return ['ok' => false, 'status' => 422, 'error' => 'Birth date cannot be in the future.'];
    }
    if ($date->diff($today)->y > 130) {
        return ['ok' => false, 'status' => 422, 'error' => 'Enter a valid birth date.'];
    }

    if (!in_array($sex, ['male', 'female'], true)) {
        return ['ok' => false, 'status' => 422, 'error' => 'Select a sex.'];
    }
    if (!in_array($civilStatus, ['single', 'married', 'widowed', 'separated', 'annulled'], true)) {
        return ['ok' => false, 'status' => 422, 'error' => 'Select a civil status.'];
    }

    if (strlen($householdNumber) > 40) {
        return ['ok' => false, 'status' => 422, 'error' => 'Household number is too long.'];
    }

    if ($householdNumber !== '') {
        $parentResident = $this->household_parent($householdNumber);
        if ($parentResident === null) {
            return ['ok' => false, 'status' => 422, 'error' => 'No registered parent was found for household number ' . $householdNumber . '.'];
        }
        $householdNumber = trim((string) ($parentResident['household_number'] ?? $householdNumber));
        $addressLine = (string) $parentResident['address_line'];
        $residentType = 'child';
    }

    if ($emailProvided && (!filter_var($email, FILTER_VALIDATE_EMAIL) || strlen($email) > 190)) {
        return ['ok' => false, 'status' => 422, 'error' => 'Enter a valid email address.'];
    }
    if ($phoneRaw !== '' && $phone === null) {
        return ['ok' => false, 'status' => 422, 'error' => 'Enter a valid Philippine mobile number (09XXXXXXXXX).'];
    }
    if (strlen($addressLine) < 5 || strlen($addressLine) > 255) {
        return ['ok' => false, 'status' => 422, 'error' => 'Enter the complete address.'];
    }

    $fullName = $firstName;
    if ($middleName !== '') {
        $fullName .= ' ' . $middleName;
    }
    $fullName .= ' ' . $lastName;
    if ($suffix !== '') {
        $fullName .= ' ' . $suffix;
    }

    $storedEmail = $emailProvided
        ? $email
        : 'member-' . bin2hex(random_bytes(12)) . '@ebarangay.local';

    $pdo = db();
    $pdo->beginTransaction();

    try {
        $existing = $pdo->prepare("SELECT email, phone FROM users WHERE email = ? OR (? IS NOT NULL AND phone = ?) LIMIT 1");
        $existing->execute([$storedEmail, $phone, $phone]);
        $existingUser = $existing->fetch();
        if ($existingUser) {
            $pdo->rollBack();
            $field = strtolower((string) $existingUser['email']) === $storedEmail ? 'email address' : 'mobile number';
            return ['ok' => false, 'status' => 409, 'error' => 'An account with this ' . $field . ' already exists.'];
        }

        $insertUser = $pdo->prepare(
            "INSERT INTO users (role_id, email, phone, password_hash, account_type, status)
             VALUES (1, ?, ?, ?, 'resident', 'active')"
        );
        $insertUser->execute([$storedEmail, $phone, password_hash(random_token(32), PASSWORD_BCRYPT)]);
        $userId = (int) $pdo->lastInsertId();
        if ($userId < 1) {
            $pdo->rollBack();
            return ['ok' => false, 'status' => 500, 'error' => 'The database is missing auto-increment user IDs. Please contact the barangay office.'];
        }
        $residentCode = resident_code_for_user($userId);

        $insertResident = $pdo->prepare(
            "INSERT INTO residents
                (user_id, resident_code, full_name, first_name, middle_name, last_name, suffix,
                 household_number, address_line, birth_date, sex, civil_status, profile_completed_at)
             VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW())"
        );
        $insertResident->execute([
            $userId,
            $residentCode,
            $fullName,
            $firstName,
            $middleName !== '' ? $middleName : null,
            $lastName,
            $suffix !== '' ? $suffix : null,
            $householdNumber !== '' ? $householdNumber : null,
            $addressLine,
            $birthDate,
            $sex,
            $civilStatus,
        ]);
        $residentId = (int) $pdo->lastInsertId();

        if ($residentType !== null && $this->resident_type_column_exists()) {
            $pdo->prepare("UPDATE residents SET resident_type = ? WHERE id = ?")
                ->execute([$residentType, $residentId]);
        }

        $pdo->commit();

        return [
            'ok' => true,
            'user_id' => $userId,
            'resident_code' => $residentCode,
            'full_name' => $fullName,
            'message' => $fullName . ' has been added with resident code ' . $residentCode . '.',
        ];
    } catch (Throwable $exception) {
        if ($pdo->inTransaction()) {
            $pdo->rollBack();
        }
        if ($exception instanceof PDOException && (string) $exception->getCode() === '23000') {
            return ['ok' => false, 'status' => 409, 'error' => 'An account with this email address or mobile number already exists.'];
        }
        throw $exception;
    }
}

public function resident_profile_record(int $userId): ?array
{
    if ($userId < 1) {
        return null;
    }

    $residentTypeSelect = $this->resident_type_column_exists() ? 'r.resident_type' : 'NULL AS resident_type';
    $statement = db()->prepare(
        "SELECT r.id, r.first_name, r.middle_name, r.last_name, r.suffix, r.full_name,
                r.birth_date, r.sex, r.civil_status, r.profile_completed_at,
                r.resident_code, r.household_number, {$residentTypeSelect}, r.address_line,
                u.email, u.account_type
         FROM residents r
         JOIN users u ON u.id = r.user_id
         WHERE r.user_id = ? AND u.deleted_at IS NULL
         LIMIT 1"
    );
    $statement->execute([$userId]);
    $row = $statement->fetch();

    return $row === false ? null : $row;
}

public function resident_can_complete_profile(array $account): bool
{
    return (string) ($account['account_type'] ?? '') === 'resident'
        || (string) ($account['role_code'] ?? '') === 'resident';
}

public function resident_needs_profile(int $userId): bool
{
    $record = resident_profile_record($userId);
    if ($record === null) {
        return resident_can_complete_profile(account_details($userId) ?? []);
    }

    if ((string) $record['account_type'] !== 'resident') {
        return false;
    }

    return $record['profile_completed_at'] === null;
}

public function resident_profile_payload(int $userId): array
{
    $record = resident_profile_record($userId);
    if ($record === null) {
        $account = account_details($userId);
        if ($account === null || !resident_can_complete_profile($account)) {
            return ['needs_onboarding' => false, 'profile' => null];
        }

        return [
            'needs_onboarding' => true,
            'profile' => [
                'first_name' => '',
                'middle_name' => '',
                'last_name' => '',
                'suffix' => '',
                'birth_date' => '',
                'sex' => '',
                'civil_status' => '',
                'resident_code' => resident_code_for_user($userId),
                'household_number' => '',
                'resident_type' => '',
                'address_line' => '',
                'email' => (string) ($account['email'] ?? ''),
            ],
        ];
    }

    return [
        'needs_onboarding' => resident_needs_profile($userId),
        'profile' => [
            'first_name' => (string) ($record['first_name'] ?? ''),
            'middle_name' => (string) ($record['middle_name'] ?? ''),
            'last_name' => (string) ($record['last_name'] ?? ''),
            'suffix' => (string) ($record['suffix'] ?? ''),
            'birth_date' => (string) ($record['birth_date'] ?? ''),
            'sex' => (string) ($record['sex'] ?? ''),
            'civil_status' => (string) ($record['civil_status'] ?? ''),
            'resident_code' => (string) ($record['resident_code'] ?? ''),
            'household_number' => $record['household_number'] !== null ? (string) $record['household_number'] : '',
            'resident_type' => (string) ($record['resident_type'] ?? ''),
            'address_line' => (string) ($record['address_line'] ?? ''),
            'email' => (string) ($record['email'] ?? ''),
        ],
    ];
}

public function save_resident_profile(int $userId, array $input): array
{
    $record = resident_profile_record($userId);
    if ($record === null) {
        $account = account_details($userId);
        if ($account === null) {
            return ['ok' => false, 'status' => 404, 'error' => 'Account was not found.'];
        }
        if (!resident_can_complete_profile($account)) {
            return ['ok' => false, 'status' => 403, 'error' => 'Only resident accounts can update this profile.'];
        }
    } elseif ((string) $record['account_type'] !== 'resident') {
        return ['ok' => false, 'status' => 403, 'error' => 'Only resident accounts can update this profile.'];
    }

    $firstName = trim((string) ($input['first_name'] ?? ''));
    $middleName = trim((string) ($input['middle_name'] ?? ''));
    $lastName = trim((string) ($input['last_name'] ?? ''));
    $suffix = trim((string) ($input['suffix'] ?? ''));
    $birthDate = trim((string) ($input['birth_date'] ?? ''));
    $sex = strtolower(trim((string) ($input['sex'] ?? '')));
    $civilStatus = strtolower(trim((string) ($input['civil_status'] ?? '')));

    $namePattern = "/^[\p{L}\s.'-]+$/u";

    if ($firstName === '' || mb_strlen($firstName) > 80 || !preg_match($namePattern, $firstName)) {
        return ['ok' => false, 'status' => 422, 'error' => 'Enter a valid first name.'];
    }
    if ($lastName === '' || mb_strlen($lastName) > 80 || !preg_match($namePattern, $lastName)) {
        return ['ok' => false, 'status' => 422, 'error' => 'Enter a valid last name.'];
    }
    if ($middleName !== '' && (mb_strlen($middleName) > 80 || !preg_match($namePattern, $middleName))) {
        return ['ok' => false, 'status' => 422, 'error' => 'Enter a valid middle name.'];
    }
    if ($suffix !== '' && (mb_strlen($suffix) > 20 || !preg_match("/^[\p{L}.'-]+$/u", $suffix))) {
        return ['ok' => false, 'status' => 422, 'error' => 'Enter a valid suffix.'];
    }

    $date = DateTimeImmutable::createFromFormat('!Y-m-d', $birthDate);
    if ($date === false || $date->format('Y-m-d') !== $birthDate) {
        return ['ok' => false, 'status' => 422, 'error' => 'Enter your birth date.'];
    }
    $today = new DateTimeImmutable('today');
    if ($date > $today) {
        return ['ok' => false, 'status' => 422, 'error' => 'Birth date cannot be in the future.'];
    }
    if ($date->diff($today)->y > 130) {
        return ['ok' => false, 'status' => 422, 'error' => 'Enter a valid birth date.'];
    }

    if (!in_array($sex, ['male', 'female'], true)) {
        return ['ok' => false, 'status' => 422, 'error' => 'Select your sex.'];
    }
    if (!in_array($civilStatus, ['single', 'married', 'widowed', 'separated', 'annulled'], true)) {
        return ['ok' => false, 'status' => 422, 'error' => 'Select your civil status.'];
    }

    $householdNumber = trim((string) ($input['household_number'] ?? ''));
    $parentName = trim((string) ($input['parent_name'] ?? ''));
    $householdLink = $this->resolve_household_link($householdNumber, $parentName, $userId);
    if (($householdLink['ok'] ?? false) !== true) {
        return [
            'ok' => false,
            'status' => (int) ($householdLink['status'] ?? 422),
            'error' => (string) ($householdLink['error'] ?? 'Unable to link your parent household.'),
        ];
    }

    $linkedParent = is_array($householdLink['parent'] ?? null) ? $householdLink['parent'] : null;
    $linkedHousehold = $linkedParent !== null ? trim((string) ($linkedParent['household_number'] ?? '')) : '';
    $linkedAddress = $linkedParent !== null ? trim((string) ($linkedParent['address_line'] ?? '')) : '';

    $fullName = $firstName;
    if ($middleName !== '') {
        $fullName .= ' ' . $middleName;
    }
    $fullName .= ' ' . $lastName;
    if ($suffix !== '') {
        $fullName .= ' ' . $suffix;
    }

    if ($record === null) {
        $statement = db()->prepare(
            "INSERT INTO residents
                (user_id, resident_code, full_name, first_name, middle_name, last_name, suffix,
                 household_number, address_line, birth_date, sex, civil_status, profile_completed_at)
             VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, NOW())"
        );
        $statement->execute([
            $userId,
            resident_code_for_user($userId),
            $fullName,
            $firstName,
            $middleName !== '' ? $middleName : null,
            $lastName,
            $suffix !== '' ? $suffix : null,
            $linkedHousehold !== '' ? $linkedHousehold : null,
            $linkedAddress,
            $birthDate,
            $sex,
            $civilStatus,
        ]);
        $residentId = (int) db()->lastInsertId();
        if ($linkedParent !== null && $this->resident_type_column_exists()) {
            db()->prepare("UPDATE residents SET resident_type = 'child' WHERE id = ?")
                ->execute([$residentId]);
        }
    } elseif ($linkedParent !== null) {
        $residentTypeSql = $this->resident_type_column_exists() ? ", resident_type = 'child'" : '';
        $statement = db()->prepare(
            "UPDATE residents
             SET first_name = ?, middle_name = ?, last_name = ?, suffix = ?, full_name = ?,
                 birth_date = ?, sex = ?, civil_status = ?, household_number = ?, address_line = ?,
                 profile_completed_at = NOW(){$residentTypeSql}
             WHERE user_id = ?"
        );
        $statement->execute([
            $firstName,
            $middleName !== '' ? $middleName : null,
            $lastName,
            $suffix !== '' ? $suffix : null,
            $fullName,
            $birthDate,
            $sex,
            $civilStatus,
            $linkedHousehold,
            $linkedAddress,
            $userId,
        ]);
    } else {
        $statement = db()->prepare(
            "UPDATE residents
             SET first_name = ?, middle_name = ?, last_name = ?, suffix = ?, full_name = ?,
                 birth_date = ?, sex = ?, civil_status = ?, profile_completed_at = NOW()
             WHERE user_id = ?"
        );
        $statement->execute([
            $firstName,
            $middleName !== '' ? $middleName : null,
            $lastName,
            $suffix !== '' ? $suffix : null,
            $fullName,
            $birthDate,
            $sex,
            $civilStatus,
            $userId,
        ]);
    }

    return [
        'ok' => true,
        'message' => 'Your profile has been saved.',
        'full_name' => $fullName,
    ];
}

public function official_resident_stats(): array
{
    $statement = db()->query(
        "SELECT COUNT(*) AS total,
                COALESCE(SUM(r.created_at >= DATE_FORMAT(NOW(), '%Y-%m-01')), 0) AS new_this_month
         FROM residents r
         JOIN users u ON u.id = r.user_id
         WHERE u.deleted_at IS NULL"
    );
    $row = $statement->fetch() ?: [];

    return [
        'total' => (int) ($row['total'] ?? 0),
        'new_this_month' => (int) ($row['new_this_month'] ?? 0),
    ];
}

public function official_resident_demographics(): array
{
    $statement = db()->query(
        "SELECT
            COUNT(*) AS total,
            COUNT(DISTINCT CASE WHEN r.household_number IS NOT NULL AND r.household_number <> '' THEN r.household_number END) AS households,
            COALESCE(SUM(r.created_at >= DATE_FORMAT(NOW(), '%Y-%m-01')), 0) AS new_this_month,
            COALESCE(SUM(CASE WHEN r.sex = 'male' THEN 1 ELSE 0 END), 0) AS male,
            COALESCE(SUM(CASE WHEN r.sex = 'female' THEN 1 ELSE 0 END), 0) AS female,
            COALESCE(SUM(CASE WHEN r.birth_date IS NOT NULL AND TIMESTAMPDIFF(YEAR, r.birth_date, CURDATE()) BETWEEN 0 AND 17 THEN 1 ELSE 0 END), 0) AS age_0_17,
            COALESCE(SUM(CASE WHEN r.birth_date IS NOT NULL AND TIMESTAMPDIFF(YEAR, r.birth_date, CURDATE()) BETWEEN 18 AND 34 THEN 1 ELSE 0 END), 0) AS age_18_34,
            COALESCE(SUM(CASE WHEN r.birth_date IS NOT NULL AND TIMESTAMPDIFF(YEAR, r.birth_date, CURDATE()) BETWEEN 35 AND 59 THEN 1 ELSE 0 END), 0) AS age_35_59,
            COALESCE(SUM(CASE WHEN r.birth_date IS NOT NULL AND TIMESTAMPDIFF(YEAR, r.birth_date, CURDATE()) >= 60 THEN 1 ELSE 0 END), 0) AS age_60_plus,
            COALESCE(SUM(CASE WHEN r.birth_date IS NOT NULL AND TIMESTAMPDIFF(YEAR, r.birth_date, CURDATE()) >= 18 THEN 1 ELSE 0 END), 0) AS voters
         FROM residents r
         JOIN users u ON u.id = r.user_id
         WHERE u.deleted_at IS NULL"
    );
    $row = $statement->fetch() ?: [];

    $total = (int) ($row['total'] ?? 0);
    $households = (int) ($row['households'] ?? 0);
    $voters = (int) ($row['voters'] ?? 0);
    $male = (int) ($row['male'] ?? 0);
    $female = (int) ($row['female'] ?? 0);
    $genderTotal = $male + $female;
    $malePct = $genderTotal > 0 ? (int) round(($male / $genderTotal) * 100) : 0;

    return [
        'total' => $total,
        'households' => $households,
        'avg_household_size' => $households > 0 ? round($total / $households, 1) : 0.0,
        'new_this_month' => (int) ($row['new_this_month'] ?? 0),
        'voters' => $voters,
        'voter_pct' => $total > 0 ? round(($voters / $total) * 100, 1) : 0.0,
        'male' => $male,
        'female' => $female,
        'male_pct' => $malePct,
        'female_pct' => $genderTotal > 0 ? 100 - $malePct : 0,
        'age_0_17' => (int) ($row['age_0_17'] ?? 0),
        'age_18_34' => (int) ($row['age_18_34'] ?? 0),
        'age_35_59' => (int) ($row['age_35_59'] ?? 0),
        'age_60_plus' => (int) ($row['age_60_plus'] ?? 0),
    ];
}

public function official_resident_population_trend(int $years = 6): array
{
    $years = max(2, min($years, 10));
    $currentYear = (int) date('Y');
    $startYear = $currentYear - ($years - 1);

    $statement = db()->query(
        "SELECT YEAR(r.created_at) AS year_created, COUNT(*) AS total
         FROM residents r
         JOIN users u ON u.id = r.user_id
         WHERE u.deleted_at IS NULL
         GROUP BY YEAR(r.created_at)"
    );
    $byYear = [];
    foreach ($statement->fetchAll() as $row) {
        $byYear[(int) $row['year_created']] = (int) $row['total'];
    }

    $before = db()->prepare(
        "SELECT COUNT(*)
         FROM residents r
         JOIN users u ON u.id = r.user_id
         WHERE u.deleted_at IS NULL AND YEAR(r.created_at) < ?"
    );
    $before->execute([$startYear]);
    $running = (int) $before->fetchColumn();

    $labels = [];
    $data = [];
    for ($year = $startYear; $year <= $currentYear; $year++) {
        $running += $byYear[$year] ?? 0;
        $labels[] = (string) $year;
        $data[] = $running;
    }

    return ['labels' => $labels, 'data' => $data];
}
}
