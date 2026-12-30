<?php
declare(strict_types=1);

date_default_timezone_set('Asia/Manila');
header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: no-store, no-cache, must-revalidate');

if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    http_response_code(405);
    echo json_encode(['ok' => false, 'message' => 'Method not allowed.']);
    exit;
}

require_once __DIR__ . '/config/db.php';

function tableExists(PDO $pdo, string $table): bool
{
    $stmt = $pdo->prepare(
        'SELECT COUNT(*)
         FROM INFORMATION_SCHEMA.TABLES
         WHERE TABLE_SCHEMA = DATABASE()
           AND TABLE_NAME = ?'
    );
    $stmt->execute([$table]);
    return (int)$stmt->fetchColumn() > 0;
}

function getColumns(PDO $pdo, string $table): array
{
    $stmt = $pdo->query("SHOW COLUMNS FROM `$table`");
    return array_column($stmt->fetchAll(), 'Field');
}

try {
    $stmt = $pdo->query(
        'SELECT
            `log_book_id`,
            `first_name`,
            `last_name`,
            `age`,
            `contact_number`,
            `email`,
            `date`,
            `time_in`
         FROM `log_book`
         ORDER BY `log_book_id` DESC'
    );
    $rows = $stmt->fetchAll();

    $booksById = [];
    if (tableExists($pdo, 'books')) {
        foreach ($pdo->query('SELECT * FROM `books`')->fetchAll() as $b) {
            $booksById[(int)$b['book_id']] = $b;
        }
    }

    $borrowingsByUser = [];
    if (tableExists($pdo, 'borrowing_records')) {
        $borrowCols = getColumns($pdo, 'borrowing_records');
        $statusCol = in_array('borrow_status', $borrowCols, true)
            ? 'borrow_status'
            : (in_array('status', $borrowCols, true) ? 'status' : null);
        $bookRefCol = in_array('copy_id', $borrowCols, true)
            ? 'copy_id'
            : (in_array('book_id', $borrowCols, true) ? 'book_id' : null);

        $bRows = $pdo->query('SELECT * FROM `borrowing_records` ORDER BY `borrow_id` DESC')->fetchAll();
        foreach ($bRows as $r) {
            $uid = isset($r['user_id']) ? (int)$r['user_id'] : 0;
            $refId = ($bookRefCol && isset($r[$bookRefCol])) ? (int)$r[$bookRefCol] : 0;
            $bStatus = ($statusCol && isset($r[$statusCol]) && $r[$statusCol] !== '')
                ? (string)$r[$statusCol]
                : 'Borrowed';

            $bookRow = $booksById[$refId] ?? null;
            $qr = $refId > 0 ? ('LIB ' . str_pad((string)$refId, 3, '0', STR_PAD_LEFT)) : '';
            $title = $bookRow['title'] ?? ($refId > 0 ? "Book #$refId" : 'Book');
            $borrowDate = (string)($r['borrow_date'] ?? '');

            if ($uid > 0) {
                if (!isset($borrowingsByUser[$uid])) {
                    $borrowingsByUser[$uid] = [];
                }
                $borrowingsByUser[$uid][] = [
                    'borrow_id'  => (int)($r['borrow_id'] ?? 0),
                    'book_id'    => $refId,
                    'qr'         => $qr,
                    'title'      => $title,
                    'borrowedAt' => $borrowDate,
                    'borrowDate' => $borrowDate,
                    'returnDate' => $r['return_date'] ?? null,
                    'status'     => $bStatus,
                ];
            }
        }
    }

    $visits = array_map(function ($r) use ($borrowingsByUser) {
        $logId = (int)$r['log_book_id'];
        $userBorrowings = $borrowingsByUser[$logId] ?? [];
        $hasUnreturned = false;

        foreach ($userBorrowings as $ub) {
            $st = strtolower((string)($ub['status'] ?? ''));
            if ($st === 'borrowed' || $st === 'overdue') {
                $hasUnreturned = true;
                break;
            }
        }

        return [
            'log_book_id'   => $logId,
            'date'          => (string)$r['date'],
            'timeIn'        => (string)$r['time_in'],
            'name'          => trim((string)$r['first_name'] . ' ' . (string)$r['last_name']),
            'age'           => $r['age'] !== null ? (int)$r['age'] : '',
            'email'         => (string)($r['email'] ?? ''),
            'contactNumber' => (string)($r['contact_number'] ?? ''),
            'borrowings'    => $userBorrowings,
            'hasUnreturned' => $hasUnreturned,
        ];
    }, $rows);

    echo json_encode([
        'ok'     => true,
        'visits' => $visits,
    ]);
} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode(['ok' => false, 'message' => 'Failed to load visitor logs.']);
}
