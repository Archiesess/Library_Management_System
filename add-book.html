<?php
declare(strict_types=1);

header('Content-Type: application/json; charset=utf-8');

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    http_response_code(405);
    echo json_encode(['ok' => false, 'message' => 'Method not allowed.']);
    exit;
}

require_once __DIR__ . '/config/db.php';

$raw = file_get_contents('php://input');
$data = json_decode($raw ?: '', true);
if (!is_array($data)) {
    http_response_code(400);
    echo json_encode(['ok' => false, 'message' => 'Invalid JSON request body.']);
    exit;
}

$email = trim((string)($data['email'] ?? ''));
$password = (string)($data['password'] ?? '');

if ($email === '' || $password === '') {
    http_response_code(422);
    echo json_encode(['ok' => false, 'message' => 'Email and password are required.']);
    exit;
}

if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    http_response_code(401);
    echo json_encode(['ok' => false, 'message' => 'Invalid email or password.']);
    exit;
}

try {
    $stmt = $pdo->prepare(
        'SELECT `librarian_id`, `full_name`, `bday`, `email`, `password_hash`, `is_active`, `date_hired`
         FROM `librarian`
         WHERE `email` = :email
         LIMIT 1'
    );
    $stmt->execute([':email' => $email]);
    $user = $stmt->fetch();

    if (!$user || !password_verify($password, (string)$user['password_hash'])) {
        http_response_code(401);
        echo json_encode(['ok' => false, 'message' => 'Invalid email or password.']);
        exit;
    }

    if ((int)$user['is_active'] !== 1) {
        http_response_code(403);
        echo json_encode(['ok' => false, 'message' => 'This librarian account is inactive. Access denied.']);
        exit;
    }

    if (session_status() === PHP_SESSION_NONE) {
        session_start();
    }
    session_regenerate_id(true);
    $_SESSION['librarian_id'] = (int)$user['librarian_id'];
    $_SESSION['email'] = (string)$user['email'];
    $_SESSION['full_name'] = (string)$user['full_name'];

    echo json_encode([
        'ok' => true,
        'librarian' => [
            'librarian_id' => (int)$user['librarian_id'],
            'full_name' => (string)$user['full_name'],
            'bday' => (string)($user['bday'] ?? ''),
            'email' => (string)$user['email'],
            'is_active' => (int)$user['is_active'],
            'date_hired' => (string)($user['date_hired'] ?? ''),
        ],
    ]);
} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode(['ok' => false, 'message' => 'Unable to verify credentials right now.']);
}