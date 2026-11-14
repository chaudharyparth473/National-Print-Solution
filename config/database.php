<?php
declare(strict_types=1);

/**
 * Database settings.
 *
 * DEFAULT = SQLite: zero setup. The database file is created automatically in
 * data/ the first time the site runs. Works with `php -S`, GitHub Codespaces, CI.
 *
 * To use MySQL / MariaDB (XAMPP) instead, either:
 *   - change 'driver' below to 'mysql' and edit the host/user/pass, or
 *   - set the environment variable NPS_DB_DRIVER=mysql (and NPS_DB_HOST,
 *     NPS_DB_PORT, NPS_DB_NAME, NPS_DB_USER, NPS_DB_PASS if needed).
 * Then open /admin/setup.php once to import the MySQL schema.
 */
return [
    'driver' => getenv('NPS_DB_DRIVER') ?: 'sqlite',   // 'sqlite' or 'mysql'

    // SQLite
    'sqlite_path' => getenv('NPS_SQLITE_PATH') ?: dirname(__DIR__) . DIRECTORY_SEPARATOR . 'data' . DIRECTORY_SEPARATOR . 'national_print_solution.sqlite',

    // MySQL / MariaDB (XAMPP defaults)
    'host' => getenv('NPS_DB_HOST') ?: '127.0.0.1',
    'port' => (int)(getenv('NPS_DB_PORT') ?: 3306),
    'name' => getenv('NPS_DB_NAME') ?: 'national_print_solution',
    'user' => getenv('NPS_DB_USER') ?: 'root',
    'pass' => getenv('NPS_DB_PASS') !== false ? (string)getenv('NPS_DB_PASS') : '',
    'charset' => 'utf8mb4',

    // First-run admin account (created automatically in SQLite mode, and by setup.php)
    'admin_email' => getenv('NPS_ADMIN_EMAIL') ?: 'admin@nationalprintsolution.local',
    'admin_pass'  => getenv('NPS_ADMIN_PASSWORD') ?: 'Admin@12345',
    'admin_name'  => 'National Print Solution Admin',
];
