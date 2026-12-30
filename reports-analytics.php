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

function formatLibCode(int $bookId): string
{
    return $bookId > 0 ? 'LIB ' . str_pad((string)$bookId, 3, '0', STR_PAD_LEFT) : '';
}

function extractYmd(?string $raw): string
{
    if (!$raw) {
        return '';
    }
    $trimmed = trim($raw);
    if (preg_match('/^\d{4}-\d{2}-\d{2}/', $trimmed, $m)) {
        return $m[0];
    }
    $ts = strtotime($trimmed);
    return $ts !== false ? date('Y-m-d', $ts) : '';
}

function matchesPeriodYmd(string $ymd, string $period, string $todayYmd, string $monthPrefix): bool
{
    if ($period === 'ALL') {
        return true;
    }
    if ($ymd === '') {
        return false;
    }
    if ($period === 'TODAY') {
        return $ymd === $todayYmd;
    }
    if ($period === 'MONTH') {
        return strpos($ymd, $monthPrefix) === 0;
    }
    return true;
}

try {
    $period = strtoupper(trim((string)($_GET['period'] ?? 'ALL')));
    if (!in_array($period, ['ALL', 'TODAY', 'MONTH'], true)) {
        $period = 'ALL';
    }
    $categoryFilter = trim((string)($_GET['category'] ?? 'ALL'));
    if ($categoryFilter === '') {
        $categoryFilter = 'ALL';
    }

    $todayYmd = date('Y-m-d');
    $monthPrefix = date('Y-m');

    // 1. Load books
    $rawBooks = tableExists($pdo, 'books')
        ? $pdo->query('SELECT * FROM `books` ORDER BY `book_id` ASC')->fetchAll()
        : [];

    $allCategories = [];
    $booksById = [];
    $booksByQr = [];
    $activeBooks = [];

    foreach ($rawBooks as $b) {
        $bookId = (int)($b['book_id'] ?? 0);
        $qr = trim((string)($b['qr'] ?? $b['qr_code'] ?? formatLibCode($bookId)));
        $catName = trim((string)($b['category_name'] ?? $b['category'] ?? ''));
        if ($catName === '') {
            $catName = isset($b['category_id']) && $b['category_id'] !== null && $b['category_id'] !== ''
                ? 'Category ' . (string)$b['category_id']
                : 'General';
        }
        $status = trim((string)($b['status'] ?? 'Available'));
        $pubYear = trim((string)($b['publication_year'] ?? ''));
        $publisher = trim((string)($b['publisher'] ?? ''));
        $author = trim((string)($b['author'] ?? ''));
        if ($author === '') {
            $author = $publisher !== ''
                ? ($publisher . ($pubYear !== '' ? " ($pubYear)" : ''))
                : '--';
        }

        if ($status !== 'Withdrawn') {
            $allCategories[$catName] = true;
        }

        $normBook = [
            'book_id' => $bookId,
            'qr' => $qr,
            'title' => (string)($b['title'] ?? 'Untitled Book'),
            'author' => $author,
            'category' => $catName,
            'status' => $status,
        ];

        if ($bookId > 0) {
            $booksById[$bookId] = $normBook;
        }
        if ($qr !== '') {
            $booksByQr[strtolower($qr)] = $normBook;
        }
        if ($status !== 'Withdrawn') {
            $activeBooks[] = $normBook;
        }
    }

    $categoriesList = array_keys($allCategories);
    natcasesort($categoriesList);
    $categoriesList = array_values($categoriesList);

    $filteredBooks = $categoryFilter === 'ALL'
        ? $activeBooks
        : array_values(array_filter(
            $activeBooks,
            static fn(array $b): bool => $b['category'] === $categoryFilter
        ));

    $allowedBookIds = [];
    $allowedQrs = [];
    foreach ($filteredBooks as $fb) {
        if ($fb['book_id'] > 0) {
            $allowedBookIds[$fb['book_id']] = true;
        }
        if ($fb['qr'] !== '') {
            $allowedQrs[strtolower($fb['qr'])] = true;
        }
    }

    $bookMatchesCategory = static function (int $bookId, string $qr) use ($categoryFilter, $allowedBookIds, $allowedQrs): bool {
        if ($categoryFilter === 'ALL') {
            return true;
        }
        if ($bookId > 0 && isset($allowedBookIds[$bookId])) {
            return true;
        }
        if ($qr !== '' && isset($allowedQrs[strtolower($qr)])) {
            return true;
        }
        return false;
    };

    // 2. Load visitor check-ins from log_book
    $visitorCheckIns = 0;
    $activityByDate = [];

    $ensureActivityDay = static function (string $ymd) use (&$activityByDate): void {
        if ($ymd === '') {
            return;
        }
        if (!isset($activityByDate[$ymd])) {
            $ts = strtotime($ymd);
            $label = $ts !== false ? date('M j', $ts) : $ymd;
            $activityByDate[$ymd] = [
                'date' => $ymd,
                'label' => $label,
                'visits' => 0,
                'borrows' => 0,
            ];
        }
    };

    if (tableExists($pdo, 'log_book')) {
        $logRows = $pdo->query('SELECT `log_book_id`, `date`, `created_at` FROM `log_book`')->fetchAll();
        foreach ($logRows as $l) {
            $ymd = extractYmd((string)($l['date'] ?? ''));
            if ($ymd === '' && !empty($l['created_at'])) {
                $ymd = extractYmd((string)$l['created_at']);
            }
            if (matchesPeriodYmd($ymd, $period, $todayYmd, $monthPrefix)) {
                $visitorCheckIns++;
                $ensureActivityDay($ymd);
                $activityByDate[$ymd]['visits']++;
            }
        }
    }

    // 3. Load borrowing_records
    $totalBorrows = 0;
    $activeLoans = 0;
    $borrowCountsByKey = [];

    if (tableExists($pdo, 'borrowing_records')) {
        $borrowCols = getColumns($pdo, 'borrowing_records');
        $statusCol = in_array('borrow_status', $borrowCols, true)
            ? 'borrow_status'
            : (in_array('status', $borrowCols, true) ? 'status' : null);
        $bookRefCol = in_array('copy_id', $borrowCols, true)
            ? 'copy_id'
            : (in_array('book_id', $borrowCols, true) ? 'book_id' : null);

        $borrowRows = $pdo->query('SELECT * FROM `borrowing_records` ORDER BY `borrow_id` DESC')->fetchAll();
        foreach ($borrowRows as $r) {
            $refId = ($bookRefCol && isset($r[$bookRefCol]) && is_numeric($r[$bookRefCol]))
                ? (int)$r[$bookRefCol]
                : 0;
            $rawRef = ($bookRefCol && isset($r[$bookRefCol])) ? trim((string)$r[$bookRefCol]) : '';

            $matchedBook = null;
            if ($refId > 0 && isset($booksById[$refId])) {
                $matchedBook = $booksById[$refId];
            } elseif ($rawRef !== '' && isset($booksByQr[strtolower($rawRef)])) {
                $matchedBook = $booksByQr[strtolower($rawRef)];
                $refId = (int)$matchedBook['book_id'];
            }

            $qr = $matchedBook['qr'] ?? ($refId > 0 ? formatLibCode($refId) : $rawRef);
            if (!$bookMatchesCategory($refId, $qr)) {
                continue;
            }

            $ymd = extractYmd((string)($r['borrow_date'] ?? ''));
            $bStatus = ($statusCol && isset($r[$statusCol]) && trim((string)$r[$statusCol]) !== '')
                ? trim((string)$r[$statusCol])
                : 'Borrowed';
            $isOpenLoan = in_array(strtolower($bStatus), ['borrowed', 'overdue'], true);

            $inPeriod = matchesPeriodYmd($ymd, $period, $todayYmd, $monthPrefix);
            if ($inPeriod) {
                $totalBorrows++;
                if ($ymd !== '') {
                    $ensureActivityDay($ymd);
                    $activityByDate[$ymd]['borrows']++;
                }

                $rankKey = $qr !== '' ? strtoupper($qr) : ('ID:' . (string)$refId);
                if ($rankKey !== 'ID:0' && $rankKey !== '') {
                    if (!isset($borrowCountsByKey[$rankKey])) {
                        $borrowCountsByKey[$rankKey] = [
                            'qr' => $qr !== '' ? $qr : $rankKey,
                            'title' => $matchedBook['title'] ?? ($refId > 0 ? "Book #$refId" : 'Unknown Title'),
                            'category' => $matchedBook['category'] ?? 'General',
                            'count' => 0,
                        ];
                    }
                    $borrowCountsByKey[$rankKey]['count']++;
                }
            }

            if ($isOpenLoan && ($period === 'ALL' || $inPeriod)) {
                $activeLoans++;
            }
        }
    }

    // 4. Collection health & category volume from filtered books
    $availableCount = 0;
    $borrowedStatusCount = 0;
    $damagedCount = 0;
    $missingCount = 0;
    $catCounts = [];
    $flagged = [];

    foreach ($filteredBooks as $fb) {
        $st = $fb['status'];
        if ($st === 'Available') {
            $availableCount++;
        } elseif ($st === 'Borrowed') {
            $borrowedStatusCount++;
        } elseif ($st === 'Damaged') {
            $damagedCount++;
            $flagged[] = $fb;
        } elseif ($st === 'Missing') {
            $missingCount++;
            $flagged[] = $fb;
        }

        $cName = $fb['category'] ?: 'General';
        $catCounts[$cName] = ($catCounts[$cName] ?? 0) + 1;
    }

    arsort($catCounts);
    $topCategories = [];
    foreach (array_slice($catCounts, 0, 6, true) as $cLabel => $cVal) {
        $topCategories[] = [
            'label' => (string)$cLabel,
            'value' => (int)$cVal,
        ];
    }

    $mostBorrowed = array_values($borrowCountsByKey);
    usort($mostBorrowed, static function (array $a, array $b): int {
        if ($b['count'] !== $a['count']) {
            return $b['count'] <=> $a['count'];
        }
        return strcmp($a['title'], $b['title']);
    });
    $mostBorrowed = array_slice($mostBorrowed, 0, 8);

    ksort($activityByDate);
    $trend = array_slice(array_values($activityByDate), -14);

    echo json_encode([
        'ok' => true,
        'period' => $period,
        'category' => $categoryFilter,
        'categories' => $categoriesList,
        'kpis' => [
            'total_books' => count($filteredBooks),
            'total_borrows' => $totalBorrows,
            'active_loans' => $activeLoans,
            'visitor_check_ins' => $visitorCheckIns,
        ],
        'health' => [
            'available' => $availableCount,
            'borrowed' => $borrowedStatusCount,
            'damaged' => $damagedCount,
            'missing' => $missingCount,
        ],
        'trend' => $trend,
        'top_categories' => $topCategories,
        'most_borrowed' => $mostBorrowed,
        'flagged_books' => $flagged,
    ], JSON_UNESCAPED_UNICODE);

} catch (Throwable $e) {
    http_response_code(500);
    echo json_encode([
        'ok' => false,
        'message' => 'Failed to load reports analytics: ' . $e->getMessage(),
    ]);
}
