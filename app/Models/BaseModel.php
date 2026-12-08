<?php

declare(strict_types=1);

namespace App\Models;

/**
 * Base class for the application's data models.
 *
 * Models encapsulate the SQL and business rules for a domain. They reuse the
 * legacy PDO connection helper (`db()`) so existing behavior is preserved while
 * keeping database access out of controllers and procedural scripts.
 */
abstract class BaseModel
{
    /**
     * Return the shared PDO connection used by the application.
     */
    protected function pdo(): \PDO
    {
        if (! function_exists('db')) {
            require_once APPPATH . 'Libraries/Legacy/backend/lib/db.php';
        }

        return \db();
    }
}
