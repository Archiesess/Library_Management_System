<?php
declare(strict_types=1);

date_default_timezone_set('Asia/Manila');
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

$firstName = trim((string)($data['first_name'] ?? ''));
$lastName = trim((string)($data['last_name'] ?? ''));
$ageRaw = $data['age'] ?? null;
$contactNumber = preg_replace('/\D/', '', (string)($data['contact_number'] ?? ''));
$email = trim((string)($data['email'] ?? ''));

if ($firstName === '' || $lastName === '' || $contactNumber === '' || $email === '') {
    http_response_code(422);
    echo json_encode(['ok' => false, 'message' => 'Please complete all required fields.']);
    exit;
}

$age = filter_var($ageRaw, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1, 'max_range' => 120]]);
if ($age === false) {
    http_response_code(422);
    echo json_encode(['ok' => false, 'message' => 'Please enter a valid age between 1 and 120.']);
    exit;
}

if (!preg_match('/^[0-9]{11}$/', $contactNumber)) {
    http_response_code(422);
    echo json_encode(['ok' => false, 'message' => 'Contact number must contain exactly 11 digits.']);
    exit;
}

if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    http_response_code(422);
    echo json_encode(['ok' => false, 'message' => 'Please enter a valid email address.']);
    exit;
}

$now = new DateTime('now');
$dateStr = $now->format('Y-m-d');
$timeInStr = $now->format('h:i A');

try {
    // Prevent accidental double tap within the same minute
    $dupStmt = $pdo->prepare(
        'SELECT `log_book_id`
         FROM `log_book`
         WHERE LOWER(`email`) = LOWER(:email)
           AND `contact_number` = :contact_number
           AND `date` = :date
           AND `time_in` = :time_in
         LIMIT 1'
    );
    $dupStmt->execute([
        ':email' => $email,
        ':contact_number' => $contactNumber,
        ':date' => $dateStr,
        ':time_in' => $timeInStr,
    ]);
    $existing = $dupStmt->fetch();

    if ($existing) {
        $logBookId = (int)$existing['log_book_id'];
    } else {
        $insStmt = $pdo->prepare(
            'INSERT INTO `log_book` (`first_name`, `last_name`, `age`, `contact_number`, `email`, `date`, `time_in`)
             VALUES (:first_name, :last_name, :age, :contact_number, :email, :date, :time_in)'
        );
        $insStmt->execute([
            ':first_name' => $firstName,
            ':last_name' => $lastName,
            ':age' => (int)$age,
            ':contact_number' => $contactNumber,
            ':email' => $email,
            ':date' => $dateStr,
            ':time_in' => $timeInStr,
        ]);
        $logBookId = (int)$pdo->lastInsertId();
    }

    http_response_code(201);
    echo json_encode([
        'ok' => true,
        'visitor' => [
            'log_book_id' => $logBookId,
            'name' => trim($firstName . ' ' . $lastName),
            'first_name' => $firstName,
            'last_name' => $lastName,
            'age' => (int)$age,
            'contact_number' => $contactNumber,
            'email' => $email,
            'date' => $dateStr,
            'time_in' => $timeInStr,
        ],
    ]);
} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode(['ok' => false, 'message' => 'Failed to save visitor attendance.']);
}