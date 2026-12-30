<?php
declare(strict_types=1);

header('Content-Type: application/json; charset=utf-8');

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    http_response_code(405);
    echo json_encode(['ok' => false, 'message' => 'Method not allowed.']);
    exit;
}

require_once __DIR__ . '/config/db.php';

if (session_status() === PHP_SESSION_NONE) {
    session_start();
}

$raw = file_get_contents('php://input');
$data = json_decode($raw ?: '', true);
if (!is_array($data)) {
    http_response_code(400);
    echo json_encode(['ok' => false, 'message' => 'Invalid JSON request body.']);
    exit;
}

$librarianId = isset($data['librarian_id']) && (int)$data['librarian_id'] > 0
    ? (int)$data['librarian_id']
    : (isset($_SESSION['librarian_id']) ? (int)$_SESSION['librarian_id'] : 1);

$fullName = trim((string)($data['full_name'] ?? ''));
$bday = trim((string)($data['bday'] ?? ''));
$email = trim((string)($data['email'] ?? ''));

if ($fullName === '' || $email === '') {
    http_response_code(422);
    echo json_encode(['ok' => false, 'message' => 'Full name and email are required.']);
    exit;
}

if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    http_response_code(422);
    echo json_encode(['ok' => false, 'message' => 'Please enter a valid email address.']);
    exit;
}

$bdayValue = null;
if ($bday !== '') {
    $bdayObj = DateTime::createFromFormat('Y-m-d', $bday);
    if (!$bdayObj || $bdayObj->format('Y-m-d') !== $bday) {
        http_response_code(422);
        echo json_encode(['ok' => false, 'message' => 'Invalid birthday format.']);
        exit;
    }
    $bdayValue = $bday;
}

try {
    $checkStmt = $pdo->prepare('SELECT `librarian_id`, `date_hired`, `is_active` FROM `librarian` WHERE `librarian_id` = :id LIMIT 1');
    $checkStmt->execute([':id' => $librarianId]);
    $current = $checkStmt->fetch();

    if (!$current) {
        http_response_code(404);
        echo json_encode(['ok' => false, 'message' => 'Librarian record not found.']);
        exit;
    }

    $dupStmt = $pdo->prepare('SELECT `librarian_id` FROM `librarian` WHERE `email` = :email AND `librarian_id` != :id LIMIT 1');
    $dupStmt->execute([
        ':email' => $email,
        ':id' => $librarianId,
    ]);
    if ($dupStmt->fetch()) {
        http_response_code(409);
        echo json_encode(['ok' => false, 'message' => 'That email is already used by another account.']);
        exit;
    }

    $updateStmt = $pdo->prepare(
        'UPDATE `librarian`
         SET `full_name` = :full_name,
             `bday` = :bday,
             `email` = :email
         WHERE `librarian_id` = :id'
    );
    $updateStmt->execute([
        ':full_name' => $fullName,
        ':bday' => $bdayValue,
        ':email' => $email,
        ':id' => $librarianId,
    ]);

    $_SESSION['librarian_id'] = $librarianId;
    $_SESSION['email'] = $email;
    $_SESSION['full_name'] = $fullName;

    echo json_encode([
        'ok' => true,
        'librarian' => [
            'librarian_id' => $librarianId,
            'full_name' => $fullName,
            'bday' => $bdayValue ?? '',
            'email' => $email,
            'is_active' => (int)($current['is_active'] ?? 1),
            'date_hired' => (string)($current['date_hired'] ?? ''),
        ],
    ]);
} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode(['ok' => false, 'message' => 'Failed to update profile in database.']);
}