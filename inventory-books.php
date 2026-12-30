<?php
header('Content-Type: application/json; charset=utf-8');

$host = '127.0.0.1';
$db   = 'dbah';
$user = 'root';
$pass = ''; // Update if your MySQL root password is set
$charset = 'utf8mb4';

$dsn = "mysql:host=$host;dbname=$db;charset=$charset";
$options = [
    PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
    PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    PDO::ATTR_EMULATE_PREPARES   => false,
];

try {
    $pdo = new PDO($dsn, $user, $pass, $options);

    $catCheck = $pdo->prepare("
        SELECT COUNT(*)
        FROM INFORMATION_SCHEMA.TABLES
        WHERE TABLE_SCHEMA = DATABASE()
          AND TABLE_NAME = 'categories'
    ");
    $catCheck->execute();
    $hasCategories = (int) $catCheck->fetchColumn() > 0;

    if ($hasCategories) {
        $stmt = $pdo->query("
            SELECT
                b.book_id,
                b.category_id,
                COALESCE(c.category_name, CONCAT('Category ', b.category_id), 'General') AS category_name,
                b.title,
                b.isbn,
                b.publisher,
                b.publication_year,
                b.synopsis,
                b.cover_image,
                COALESCE(b.total_copies, 1) AS total_copies,
                COALESCE(b.available_copies, 1) AS available_copies,
                COALESCE(b.status, 'Available') AS status,
                b.created_at,
                b.updated_at
            FROM `books` b
            LEFT JOIN `categories` c ON b.category_id = c.category_id
            ORDER BY b.book_id ASC
        ");
    } else {
        $stmt = $pdo->query("
            SELECT
                book_id,
                category_id,
                CASE
                    WHEN category_id IS NULL THEN 'General'
                    ELSE CONCAT('Category ', category_id)
                END AS category_name,
                title,
                isbn,
                publisher,
                publication_year,
                synopsis,
                cover_image,
                COALESCE(total_copies, 1) AS total_copies,
                COALESCE(available_copies, 1) AS available_copies,
                COALESCE(status, 'Available') AS status,
                created_at,
                updated_at
            FROM `books`
            ORDER BY book_id ASC
        ");
    }

    $books = $stmt->fetchAll();

    $totalActive = 0;
    $availableCount = 0;
    $borrowedCount = 0;
    $damagedMissingCount = 0;

    foreach ($books as $book) {
        $status = trim((string) ($book['status'] ?? 'Available'));
        if (strcasecmp($status, 'Withdrawn') !== 0) {
            $totalActive++;
        }
        if (strcasecmp($status, 'Available') === 0) {
            $availableCount++;
        } elseif (strcasecmp($status, 'Borrowed') === 0) {
            $borrowedCount++;
        } elseif (strcasecmp($status, 'Damaged') === 0 || strcasecmp($status, 'Missing') === 0) {
            $damagedMissingCount++;
        }
    }

    echo json_encode([
        'ok'      => true,
        'success' => true,
        'count'   => count($books),
        'stats'   => [
            'total'           => $totalActive,
            'available'       => $availableCount,
            'borrowed'        => $borrowedCount,
            'damaged_missing' => $damagedMissingCount,
        ],
        'books'   => $books,
    ], JSON_UNESCAPED_UNICODE);

} catch (Throwable $e) {
    http_response_code(500);
    echo json_encode([
        'ok'      => false,
        'success' => false,
        'message' => 'Failed to load books: ' . $e->getMessage(),
    ]);
}
