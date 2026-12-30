<?php
declare(strict_types=1);

header('Content-Type: application/json; charset=utf-8');

if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    http_response_code(405);
    echo json_encode(['ok' => false, 'message' => 'Method not allowed.']);
    exit;
}

require_once __DIR__ . '/config/db.php';

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

$librarianId = isset($_SESSION['librarian_id']) ? (int)$_SESSION['librarian_id'] : 0;

try {
    if ($librarianId > 0) {
        $stmt = $pdo->prepare(
            'SELECT `librarian_id`, `full_name`, `bday`, `email`, `is_active`, `date_hired`
             FROM `librarian`
             WHERE `librarian_id` = :id
             LIMIT 1'
        );
        $stmt->execute([':id' => $librarianId]);
        $row = $stmt->fetch();
    } else {
        // Fallback to the first active librarian row while login session wiring is in progress
        $stmt = $pdo->query(
            'SELECT `librarian_id`, `full_name`, `bday`, `email`, `is_active`, `date_hired`
             FROM `librarian`
             ORDER BY `librarian_id` ASC
             LIMIT 1'
        );
        $row = $stmt->fetch();
    }

    if (!$row) {
        http_response_code(404);
        echo json_encode(['ok' => false, 'message' => 'Librarian profile not found.']);
        exit;
    }

    echo json_encode([
        'ok' => true,
        'librarian' => [
            'librarian_id' => (int)$row['librarian_id'],
            'full_name' => (string)$row['full_name'],
            'bday' => (string)($row['bday'] ?? ''),
            'email' => (string)($row['email'] ?? ''),
            'is_active' => (int)($row['is_active'] ?? 1),
            'date_hired' => (string)($row['date_hired'] ?? ''),
        ],
    ]);
} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode(['ok' => false, 'message' => 'Failed to load librarian profile.']);
}