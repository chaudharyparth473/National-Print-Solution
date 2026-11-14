<?php
declare(strict_types=1);

/**
 * Router for PHP's built-in web server:  php -S 0.0.0.0:8000 router.php
 *
 * Does two things:
 *  1. Blocks direct downloads of private files (database, SQL, config, legacy code).
 *  2. Lets everything else be served normally (PHP pages, CSS, JS, images).
 * (Apache/XAMPP users are protected by the .htaccess files instead.)
 */
$path = rawurldecode((string)parse_url($_SERVER['REQUEST_URI'] ?? '/', PHP_URL_PATH));

if (preg_match('#(^|/)(data|database|config|legacy|tests|\.git|\.github|\.devcontainer)(/|$)#i', $path)
    || preg_match('#\.(sqlite|sqlite3|db|sql|md|sh|yml|yaml|json|lock)$#i', $path)
    || preg_match('#(^|/)router\.php$#i', $path)) {
    http_response_code(403);
    header('Content-Type: text/plain; charset=utf-8');
    echo "403 Forbidden";
    return true;
}

return false; // let the built-in server handle the request
