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

$customIdRaw = isset($data['librarian_id']) && $data['librarian_id'] !== '' ? $data['librarian_id'] : null;
$fullName = trim((string)($data['full_name'] ?? ''));
$bday = trim((string)($data['bday'] ?? ''));
$email = trim((string)($data['email'] ?? ''));
$password = (string)($data['password'] ?? '');
$dateHired = trim((string)($data['date_hired'] ?? ''));
$isActive = 1;

if ($fullName === '' || $bday === '' || $email === '' || $password === '' || $dateHired === '') {
    http_response_code(422);
    echo json_encode(['ok' => false, 'message' => 'All required fields must be filled out.']);
    exit;
}

if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
    http_response_code(422);
    echo json_encode(['ok' => false, 'message' => 'Please enter a valid email address.']);
    exit;
}

if (strlen($password) < 8) {
    http_response_code(422);
    echo json_encode(['ok' => false, 'message' => 'Password must be at least 8 characters.']);
    exit;
}

$bdayObj = DateTime::createFromFormat('Y-m-d', $bday);
if (!$bdayObj || $bdayObj->format('Y-m-d') !== $bday) {
    http_response_code(422);
    echo json_encode(['ok' => false, 'message' => 'Invalid birthday format.']);
    exit;
}

$hiredObj = DateTime::createFromFormat('Y-m-d', $dateHired);
if (!$hiredObj || $hiredObj->format('Y-m-d') !== $dateHired) {
    http_response_code(422);
    echo json_encode(['ok' => false, 'message' => 'Invalid date hired format.']);
    exit;
}

$librarianId = null;
if ($customIdRaw !== null) {
    if (filter_var($customIdRaw, FILTER_VALIDATE_INT, ['options' => ['min_range' => 1]]) === false) {
        http_response_code(422);
        echo json_encode(['ok' => false, 'message' => 'Librarian ID must be a positive integer.']);
        exit;
    }
    $librarianId = (int)$customIdRaw;
}

try {
    $dupStmt = $pdo->prepare(
        'SELECT librarian_id FROM `librarian` WHERE email = :email LIMIT 1'
    );
    $dupStmt->execute([
        ':email' => $email,
    ]);
    if ($dupStmt->fetch()) {
        http_response_code(409);
        echo json_encode(['ok' => false, 'message' => 'Email is already registered.']);
        exit;
    }

    if ($librarianId !== null) {
        $idStmt = $pdo->prepare('SELECT librarian_id FROM `librarian` WHERE librarian_id = :id LIMIT 1');
        $idStmt->execute([':id' => $librarianId]);
        if ($idStmt->fetch()) {
            http_response_code(409);
            echo json_encode(['ok' => false, 'message' => 'Librarian ID is already in use.']);
            exit;
        }
    }

    $passwordHash = password_hash($password, PASSWORD_DEFAULT);
    if ($passwordHash === false) {
        http_response_code(500);
        echo json_encode(['ok' => false, 'message' => 'Failed to hash password.']);
        exit;
    }

    $pdo->beginTransaction();

    if ($librarianId !== null) {
        $insertStmt = $pdo->prepare(
            'INSERT INTO `librarian` (`librarian_id`, `full_name`, `bday`, `email`, `password_hash`, `is_active`, `date_hired`)
             VALUES (:librarian_id, :full_name, :bday, :email, :password_hash, :is_active, :date_hired)'
        );
        $insertStmt->execute([
            ':librarian_id' => $librarianId,
            ':full_name' => $fullName,
            ':bday' => $bday,
            ':email' => $email,
            ':password_hash' => $passwordHash,
            ':is_active' => $isActive,
            ':date_hired' => $dateHired,
        ]);
        $createdId = $librarianId;
    } else {
        $insertStmt = $pdo->prepare(
            'INSERT INTO `librarian` (`full_name`, `bday`, `email`, `password_hash`, `is_active`, `date_hired`)
             VALUES (:full_name, :bday, :email, :password_hash, :is_active, :date_hired)'
        );
        $insertStmt->execute([
            ':full_name' => $fullName,
            ':bday' => $bday,
            ':email' => $email,
            ':password_hash' => $passwordHash,
            ':is_active' => $isActive,
            ':date_hired' => $dateHired,
        ]);
        $createdId = (int)$pdo->lastInsertId();
    }

    $pdo->commit();

    if (session_status() === PHP_SESSION_NONE) {
        session_start();
    }
    session_regenerate_id(true);
    $_SESSION['librarian_id'] = $createdId;
    $_SESSION['email'] = $email;
    $_SESSION['full_name'] = $fullName;

    http_response_code(201);
    echo json_encode([
        'ok' => true,
        'librarian' => [
            'librarian_id' => $createdId,
            'full_name' => $fullName,
            'bday' => $bday,
            'email' => $email,
            'is_active' => $isActive,
            'date_hired' => $dateHired,
        ],
    ]);
} catch (PDOException $e) {
    if ($pdo->inTransaction()) {
        $pdo->rollBack();
    }
    http_response_code(500);
    echo json_encode(['ok' => false, 'message' => 'Could not save librarian account.']);
}