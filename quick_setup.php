<?php
declare(strict_types=1);

/**
 * Quick DB setup for National Print Solution
 * Run: http://localhost:8000/quick_setup.php
 */

$host = '127.0.0.1';
$port = 3306;
$user = 'root';
$pass = ''; // XAMPP default is usually empty
$dbName = 'national_print_solution';

$sqlFile = __DIR__ . '/database/national_print_solution.sql';

echo "<pre>";
echo "Starting setup...\n";

require_once __DIR__ . '/api/_bootstrap.php';
if (db_is_sqlite()) {
    // SQLite mode (default): everything is created automatically by db().
    try {
        db();
        $c = db_config();
        echo "SQLite database ready.\n";
        echo "Admin login: {$c['admin_email']}\n";
        echo "Admin password: {$c['admin_pass']}\n";
        echo "Now open: http://localhost:8000/admin/\n";
    } catch (Throwable $e) {
        echo "ERROR: " . $e->getMessage() . "\n";
    }
    echo "</pre>";
    exit;
}

try {
    // connect mysql (without db)
    $pdo = new PDO(
        "mysql:host={$host};port={$port};charset=utf8mb4",
        $user,
        $pass,
        [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_EMULATE_PREPARES => false,
        ]
    );

    // import full schema + seed
    if (!file_exists($sqlFile)) {
        throw new RuntimeException("SQL file not found: {$sqlFile}");
    }

    $sql = file_get_contents($sqlFile);
    if ($sql === false) {
        throw new RuntimeException("Could not read SQL file.");
    }

    // split statements safely (simple splitter, enough for this SQL file)
    $sql = preg_replace('/^\xEF\xBB\xBF/', '', $sql); // remove BOM
    $lines = preg_split("/\r\n|\n|\r/", $sql);
    $statements = [];
    $buffer = '';

    foreach ($lines as $line) {
        $trim = trim($line);
        if ($trim === '' || substr($trim, 0, 2) === "--") {
            continue;
        }
        $buffer .= $line . "\n";
        if (preg_match('/;\s*$/', trim($buffer))) {
            $statements[] = $buffer;
            $buffer = '';
        }
    }
    if (trim($buffer) !== '') {
        $statements[] = $buffer;
    }

    foreach ($statements as $stmt) {
        $pdo->exec($stmt);
    }

    echo "Database + tables imported successfully.\n";

    // connect selected db
    $pdoDb = new PDO(
        "mysql:host={$host};port={$port};dbname={$dbName};charset=utf8mb4",
        $user,
        $pass,
        [
            PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
            PDO::ATTR_EMULATE_PREPARES => false,
        ]
    );

    // create admin user if not exists
    $adminEmail = 'admin@nationalprintsolution.local';
    $adminPass = 'Admin@12345';
    $adminName = 'National Print Solution Admin';

    $check = $pdoDb->prepare("SELECT id FROM users WHERE email = :email LIMIT 1");
    $check->execute([':email' => $adminEmail]);
    $exists = $check->fetchColumn();

    if (!$exists) {
        $hash = password_hash($adminPass, PASSWORD_BCRYPT);
        $ins = $pdoDb->prepare("
            INSERT INTO users (email, password_hash, name, role, is_active)
            VALUES (:email, :hash, :name, 'admin', 1)
        ");
        $ins->execute([
            ':email' => $adminEmail,
            ':hash'  => $hash,
            ':name'  => $adminName,
        ]);
        echo "Admin user created.\n";
    } else {
        echo "Admin already exists.\n";
    }

    echo "DONE.\n";
    echo "Admin login: {$adminEmail}\n";
    echo "Admin password: {$adminPass}\n";
    echo "Now open: your site URL + /admin/\n";
} catch (Throwable $e) {
    echo "ERROR: " . $e->getMessage() . "\n";
}

echo "</pre>";
