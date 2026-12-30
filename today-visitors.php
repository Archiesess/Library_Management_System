<?php
header('Content-Type: application/json; charset=utf-8');

$host = '127.0.0.1';
$db   = 'dbah';
$user = 'root';
$pass = ''; // Update if your XAMPP MySQL root password is set
$charset = 'utf8mb4';

$dsn = "mysql:host=$host;dbname=$db;charset=$charset";
$options = [
    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES   => false,
];

try {
    $pdo = new PDO($dsn, $user, $pass, $options);

    // Optional ?date=YYYY-MM-DD override for testing; defaults to today's server date
    $requestedDate = trim((string) ($_GET['date'] ?? ''));
    $targetDate = preg_match('/^\d{4}-\d{2}-\d{2}$/', $requestedDate)
        ? $requestedDate
        : date('Y-m-d');

    $q = trim((string) ($_GET['q'] ?? ''));

    $sql = "
        SELECT
            log_book_id,
            first_name,
            last_name,
            TRIM(CONCAT(COALESCE(first_name, ''), ' ', COALESCE(last_name, ''))) AS name,
            age,
            contact_number,
            email,
            date,
            time_in,
            created_at
        FROM `log_book`
        WHERE DATE(`date`) = :target_date
    ";
    $params = [':target_date' => $targetDate];

    if ($q !== '') {
        $sql .= "
            AND (
                LOWER(TRIM(CONCAT(COALESCE(first_name, ''), ' ', COALESCE(last_name, '')))) LIKE LOWER(:q)
                OR LOWER(COALESCE(email, '')) LIKE LOWER(:q)
                OR REPLACE(COALESCE(contact_number, ''), ' ', '') LIKE :q_digits
            )
        ";
        $params[':q'] = '%' . $q . '%';
        $params[':q_digits'] = '%' . preg_replace('/\s+/', '', $q) . '%';
    }

    $sql .= " ORDER BY log_book_id DESC";

    $stmt = $pdo->prepare($sql);
    $stmt->execute($params);
    $visitors = $stmt->fetchAll();

    foreach ($visitors as &$v) {
        $v['user_id'] = (int) $v['log_book_id'];
        $v['todayTimeIn'] = $v['time_in'] ?? '';
    }
    unset($v);

    echo json_encode([
        'ok'       => true,
        'success'  => true,
        'date'     => $targetDate,
        'count'    => count($visitors),
        'visitors' => $visitors,
    ], JSON_UNESCAPED_UNICODE);

} catch (Throwable $e) {
    http_response_code(500);
    echo json_encode([
        'ok'      => false,
        'success' => false,
        'message' => 'Failed to load today\'s visitors: ' . $e->getMessage(),
    ]);
}
