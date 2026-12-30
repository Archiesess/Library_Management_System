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

function tableExists(PDO $pdo, string $table): bool {
    $stmt = $pdo->prepare("
        SELECT COUNT(*)
        FROM INFORMATION_SCHEMA.TABLES
        WHERE TABLE_SCHEMA = DATABASE()
          AND TABLE_NAME = ?
    ");
    $stmt->execute([$table]);
    return (int) $stmt->fetchColumn() > 0;
}

function getColumns(PDO $pdo, string $table): array {
    $stmt = $pdo->query("SHOW COLUMNS FROM `$table`");
    return array_column($stmt->fetchAll(), 'Field');
}

function resolveBook(PDO $pdo, $bookIdRaw, string $qrRaw): ?array {
    if ($bookIdRaw !== null && $bookIdRaw !== '' && is_numeric($bookIdRaw)) {
        $stmt = $pdo->prepare("SELECT * FROM `books` WHERE `book_id` = ? LIMIT 1");
        $stmt->execute([(int) $bookIdRaw]);
        $row = $stmt->fetch();
        if ($row) return $row;
    }

    $qrClean = trim($qrRaw);
    if ($qrClean !== '' && preg_match('/^LIB\s*0*(\d+)/i', $qrClean, $m)) {
        $stmt = $pdo->prepare("SELECT * FROM `books` WHERE `book_id` = ? LIMIT 1");
        $stmt->execute([(int) $m[1]]);
        $row = $stmt->fetch();
        if ($row) return $row;
    }

    return null;
}

function resolveLibrarianId(PDO $pdo, $requestedId): int {
    $hasLibTable = tableExists($pdo, 'librarian');
    if (!$hasLibTable) {
        return (is_numeric($requestedId) && (int) $requestedId > 0) ? (int) $requestedId : 1;
    }

    if (is_numeric($requestedId) && (int) $requestedId > 0) {
        $stmt = $pdo->prepare("SELECT `librarian_id` FROM `librarian` WHERE `librarian_id` = ? LIMIT 1");
        $stmt->execute([(int) $requestedId]);
        $found = $stmt->fetchColumn();
        if ($found !== false) return (int) $found;
    }

    $stmt = $pdo->query("SELECT `librarian_id` FROM `librarian` WHERE `is_active` = 1 ORDER BY `librarian_id` ASC LIMIT 1");
    $active = $stmt->fetchColumn();
    if ($active !== false) return (int) $active;

    $stmt = $pdo->query("SELECT `librarian_id` FROM `librarian` ORDER BY `librarian_id` ASC LIMIT 1");
    $any = $stmt->fetchColumn();
    return $any !== false ? (int) $any : 1;
}

try {
    $pdo = new PDO($dsn, $user, $pass, $options);
    $input = json_decode(file_get_contents('php://input'), true);
    if (!is_array($input)) {
        $input = $_POST;
    }

    $action = trim((string) ($input['action'] ?? ''));
    $bookIdRaw = $input['book_id'] ?? null;
    $qrRaw = (string) ($input['qr'] ?? '');
    $userId = isset($input['user_id']) && is_numeric($input['user_id']) ? (int) $input['user_id'] : null;
    $requestedLibrarianId = $input['librarian_id'] ?? null;
    $newStatus = trim((string) ($input['status'] ?? ''));

    if (!in_array($action, ['borrow', 'return', 'status'], true)) {
        http_response_code(400);
        echo json_encode(['ok' => false, 'success' => false, 'message' => 'Invalid action.']);
        exit;
    }

    $pdo->beginTransaction();

    $book = resolveBook($pdo, $bookIdRaw, $qrRaw);
    if (!$book) {
        $pdo->rollBack();
        http_response_code(404);
        echo json_encode(['ok' => false, 'success' => false, 'message' => 'Book not found in database.']);
        exit;
    }

    $bookId = (int) $book['book_id'];
    $librarianId = resolveLibrarianId($pdo, $requestedLibrarianId);
    $bookCols = getColumns($pdo, 'books');
    $hasBorrowTable = tableExists($pdo, 'borrowing_records');
    $borrowCols = $hasBorrowTable ? getColumns($pdo, 'borrowing_records') : [];
    $statusCol = in_array('borrow_status', $borrowCols, true)
        ? 'borrow_status'
        : (in_array('status', $borrowCols, true) ? 'status' : null);

    $today = date('Y-m-d');
    $finalBookStatus = $book['status'] ?? 'Available';
    $borrowIdCreated = null;

    if ($action === 'borrow') {
        if (!$userId) {
            $pdo->rollBack();
            http_response_code(400);
            echo json_encode(['ok' => false, 'success' => false, 'message' => 'Please select a visitor from today\'s log_book first.']);
            exit;
        }

        if (tableExists($pdo, 'log_book')) {
            $logCheck = $pdo->prepare("SELECT `log_book_id` FROM `log_book` WHERE `log_book_id` = ? LIMIT 1");
            $logCheck->execute([$userId]);
            if ($logCheck->fetchColumn() === false) {
                $pdo->rollBack();
                http_response_code(400);
                echo json_encode(['ok' => false, 'success' => false, 'message' => 'Selected visitor log_book entry was not found.']);
                exit;
            }
        }

        $finalBookStatus = 'Borrowed';

        if ($hasBorrowTable) {
            $insertCols = [];
            $insertVals = [];

            if (in_array('user_id', $borrowCols, true)) {
                $insertCols[] = '`user_id`';
                $insertVals[] = $userId;
            }
            if (in_array('copy_id', $borrowCols, true)) {
                $insertCols[] = '`copy_id`';
                $insertVals[] = $bookId;
            } elseif (in_array('book_id', $borrowCols, true)) {
                $insertCols[] = '`book_id`';
                $insertVals[] = $bookId;
            }
            if (in_array('librarian_id', $borrowCols, true)) {
                $insertCols[] = '`librarian_id`';
                $insertVals[] = $librarianId;
            }
            if (in_array('borrow_date', $borrowCols, true)) {
                $insertCols[] = '`borrow_date`';
                $insertVals[] = $today;
            }
            if (in_array('return_date', $borrowCols, true)) {
                $insertCols[] = '`return_date`';
                $insertVals[] = null;
            }
            if ($statusCol) {
                $insertCols[] = "`$statusCol`";
                $insertVals[] = 'Borrowed';
            }

            if (!empty($insertCols)) {
                $sql = sprintf(
                    "INSERT INTO `borrowing_records` (%s) VALUES (%s)",
                    implode(', ', $insertCols),
                    implode(', ', array_fill(0, count($insertCols), '?'))
                );
                $stmt = $pdo->prepare($sql);
                $stmt->execute($insertVals);
                $borrowIdCreated = (int) $pdo->lastInsertId();
            }
        }
    } elseif ($action === 'return') {
        $finalBookStatus = $newStatus !== '' ? $newStatus : 'Available';

        if ($hasBorrowTable && $statusCol) {
            $setParts = ["`$statusCol` = ?"];
            $params = [$finalBookStatus === 'Available' ? 'Returned' : $finalBookStatus];

            if (in_array('return_date', $borrowCols, true)) {
                $setParts[] = "`return_date` = COALESCE(`return_date`, ?)";
                $params[] = $today;
            }

            $whereCol = in_array('copy_id', $borrowCols, true)
                ? 'copy_id'
                : (in_array('book_id', $borrowCols, true) ? 'book_id' : null);

            if ($whereCol) {
                $params[] = $bookId;
                $sql = "UPDATE `borrowing_records`
                        SET " . implode(', ', $setParts) . "
                        WHERE `$whereCol` = ?
                          AND `$statusCol` IN ('Borrowed', 'Overdue')";
                $stmt = $pdo->prepare($sql);
                $stmt->execute($params);
            }
        }
    } elseif ($action === 'status') {
        $allowed = ['Available', 'Borrowed', 'Damaged', 'Missing', 'Withdrawn'];
        if (!in_array($newStatus, $allowed, true)) {
            $pdo->rollBack();
            http_response_code(400);
            echo json_encode(['ok' => false, 'success' => false, 'message' => 'Invalid book status.']);
            exit;
        }
        $finalBookStatus = $newStatus;

        if ($hasBorrowTable && $statusCol && $finalBookStatus !== 'Borrowed') {
            $setParts = ["`$statusCol` = ?"];
            $params = [$finalBookStatus === 'Available' ? 'Returned' : $finalBookStatus];

            if (in_array('return_date', $borrowCols, true)) {
                $setParts[] = "`return_date` = COALESCE(`return_date`, ?)";
                $params[] = $today;
            }

            $whereCol = in_array('copy_id', $borrowCols, true)
                ? 'copy_id'
                : (in_array('book_id', $borrowCols, true) ? 'book_id' : null);

            if ($whereCol) {
                $params[] = $bookId;
                $sql = "UPDATE `borrowing_records`
                        SET " . implode(', ', $setParts) . "
                        WHERE `$whereCol` = ?
                          AND `$statusCol` IN ('Borrowed', 'Overdue')";
                $stmt = $pdo->prepare($sql);
                $stmt->execute($params);
            }
        }
    }

    $updateSets = [];
    $updateParams = [];

    if (in_array('status', $bookCols, true)) {
        $updateSets[] = "`status` = ?";
        $updateParams[] = $finalBookStatus;
    }

    if (in_array('available_copies', $bookCols, true)) {
        $totalCopies = max(1, (int) ($book['total_copies'] ?? 1));
        $availCopies = ($finalBookStatus === 'Available') ? $totalCopies : 0;
        $updateSets[] = "`available_copies` = ?";
        $updateParams[] = $availCopies;
    }

    if (in_array('updated_at', $bookCols, true)) {
        $updateSets[] = "`updated_at` = NOW()";
    }

    if (!empty($updateSets)) {
        $updateParams[] = $bookId;
        $updSql = "UPDATE `books` SET " . implode(', ', $updateSets) . " WHERE `book_id` = ?";
        $updStmt = $pdo->prepare($updSql);
        $updStmt->execute($updateParams);
    }

    $pdo->commit();

    echo json_encode([
        'ok'           => true,
        'success'      => true,
        'borrow_id'    => $borrowIdCreated,
        'book_id'      => $bookId,
        'user_id'      => $userId,
        'librarian_id' => $librarianId,
        'status'       => $finalBookStatus,
    ], JSON_UNESCAPED_UNICODE);

} catch (Throwable $e) {
    if (isset($pdo) && $pdo->inTransaction()) {
        $pdo->rollBack();
    }
    http_response_code(500);
    echo json_encode([
        'ok'      => false,
        'success' => false,
        'message' => 'Borrow/status update failed: ' . $e->getMessage(),
    ]);
}
