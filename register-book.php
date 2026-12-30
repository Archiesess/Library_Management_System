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

function getTableColumns(PDO $pdo, string $table): array {
    $stmt = $pdo->query("SHOW COLUMNS FROM `$table`");
    return array_column($stmt->fetchAll(), 'Field');
}

try {
    $pdo = new PDO($dsn, $user, $pass, $options);
    $input = json_decode(file_get_contents('php://input'), true);
    if (!is_array($input)) {
        $input = $_POST;
    }

    $existingBookId = isset($input['existing_book_id']) && is_numeric($input['existing_book_id'])
        ? (int) $input['existing_book_id']
        : null;
    $copies = min(50, max(1, (int) ($input['copies'] ?? 1)));

    $pdo->beginTransaction();

    $isNewTitle = false;
    $bookId = 0;
    $title = trim((string) ($input['title'] ?? ''));
    $isbn = trim((string) ($input['isbn'] ?? ''));
    $publisher = trim((string) ($input['publisher'] ?? ''));
    $year = trim((string) ($input['year'] ?? $input['publication_year'] ?? ''));
    $synopsis = trim((string) ($input['synopsis'] ?? ''));
    $coverImage = trim((string) ($input['cover_image'] ?? ''));
    $categoryId = (isset($input['category_id']) && $input['category_id'] !== '' && is_numeric($input['category_id']))
        ? (int) $input['category_id']
        : null;
    $authors = is_array($input['authors'] ?? null)
        ? array_values(array_filter(array_map(fn($a) => trim((string) $a), $input['authors'])))
        : [];

    if ($existingBookId) {
        $stmt = $pdo->prepare("SELECT * FROM `books` WHERE `book_id` = ? LIMIT 1");
        $stmt->execute([$existingBookId]);
        $existingRow = $stmt->fetch();
        if (!$existingRow) {
            throw new RuntimeException('Existing book record was not found.');
        }
        $bookId = (int) $existingRow['book_id'];
        $title = (string) ($existingRow['title'] ?? $title);
        $isbn = (string) ($existingRow['isbn'] ?? $isbn);
        $publisher = (string) ($existingRow['publisher'] ?? $publisher);
        $year = (string) ($existingRow['publication_year'] ?? $year);
        $synopsis = (string) ($existingRow['synopsis'] ?? $synopsis);
        $coverImage = (string) ($existingRow['cover_image'] ?? $coverImage);
        $categoryId = $existingRow['category_id'] ?? $categoryId;
    } else {
        if ($title === '') {
            http_response_code(400);
            echo json_encode(['ok' => false, 'success' => false, 'message' => 'Book Title is required.']);
            $pdo->rollBack();
            exit;
        }

        $bookCols = getTableColumns($pdo, 'books');
        $insertCols = [];
        $insertVals = [];

        $candidates = [
            'category_id'      => $categoryId,
            'title'            => $title,
            'isbn'             => $isbn !== '' ? $isbn : null,
            'publisher'        => $publisher !== '' ? $publisher : null,
            'publication_year' => $year !== '' ? $year : null,
            'synopsis'         => $synopsis !== '' ? $synopsis : null,
            'cover_image'      => $coverImage !== '' ? $coverImage : null,
            'total_copies'     => $copies,
            'available_copies' => $copies,
            'status'           => 'Available',
        ];

        foreach ($candidates as $col => $val) {
            if (in_array($col, $bookCols, true)) {
                $insertCols[] = "`$col`";
                $insertVals[] = $val;
            }
        }

        if (empty($insertCols)) {
            throw new RuntimeException('No matching columns found in the books table.');
        }

        $sql = sprintf(
            "INSERT INTO `books` (%s) VALUES (%s)",
            implode(', ', $insertCols),
            implode(', ', array_fill(0, count($insertCols), '?'))
        );
        $stmt = $pdo->prepare($sql);
        $stmt->execute($insertVals);
        $bookId = (int) $pdo->lastInsertId();
        $isNewTitle = true;

        if (!empty($authors) && tableExists($pdo, 'authors') && tableExists($pdo, 'book_authors')) {
            $findAuthor = $pdo->prepare("SELECT `author_id` FROM `authors` WHERE `author_name` = ? LIMIT 1");
            $insertAuthor = $pdo->prepare("INSERT INTO `authors` (`author_name`) VALUES (?)");
            $linkAuthor = $pdo->prepare("INSERT IGNORE INTO `book_authors` (`book_id`, `author_id`) VALUES (?, ?)");

            foreach ($authors as $authorName) {
                $findAuthor->execute([$authorName]);
                $authorId = $findAuthor->fetchColumn();
                if (!$authorId) {
                    $insertAuthor->execute([$authorName]);
                    $authorId = (int) $pdo->lastInsertId();
                }
                $linkAuthor->execute([$bookId, (int) $authorId]);
            }
        }
    }

    $createdCopies = [];
    $qrs = [];

    if (tableExists($pdo, 'book_copies')) {
        $maxCopyStmt = $pdo->prepare("SELECT COALESCE(MAX(`copy_number`), 0) FROM `book_copies` WHERE `book_id` = ?");
        $maxCopyStmt->execute([$bookId]);
        $startCopyNum = (int) $maxCopyStmt->fetchColumn();

        $copyCols = getTableColumns($pdo, 'book_copies');
        $hasQrCol = in_array('qr_code', $copyCols, true);

        for ($i = 1; $i <= $copies; $i++) {
            $copyNum = $startCopyNum + $i;
            $qr = 'LIB ' . str_pad((string) $bookId, 3, '0', STR_PAD_LEFT) . '-' . $copyNum;

            if ($hasQrCol) {
                $insCopy = $pdo->prepare("INSERT INTO `book_copies` (`book_id`, `copy_number`, `status`, `qr_code`) VALUES (?, ?, 'Available', ?)");
                $insCopy->execute([$bookId, $copyNum, $qr]);
            } else {
                $insCopy = $pdo->prepare("INSERT INTO `book_copies` (`book_id`, `copy_number`, `status`) VALUES (?, ?, 'Available')");
                $insCopy->execute([$bookId, $copyNum]);
            }

            $qrs[] = $qr;
            $createdCopies[] = [
                'book_id'          => $bookId,
                'qr'               => $qr,
                'title'            => $title,
                'author'           => !empty($authors) ? implode(', ', $authors) : ($publisher ?: '--'),
                'publisher'        => $publisher,
                'publication_year' => $year,
                'isbn'             => $isbn,
                'category_id'      => $categoryId,
                'synopsis'         => $synopsis,
                'cover_image'      => $coverImage,
                'status'           => 'Available',
                'copy_number'      => $copyNum,
                'copyCount'        => $startCopyNum + $copies,
            ];
        }
    } else {
        for ($i = 1; $i <= $copies; $i++) {
            $qr = 'LIB ' . str_pad((string) $bookId, 3, '0', STR_PAD_LEFT) . ($copies > 1 ? "-{$i}" : '');
            $qrs[] = $qr;
            $createdCopies[] = [
                'book_id'          => $bookId,
                'qr'               => $qr,
                'title'            => $title,
                'author'           => !empty($authors) ? implode(', ', $authors) : ($publisher ?: '--'),
                'publisher'        => $publisher,
                'publication_year' => $year,
                'isbn'             => $isbn,
                'category_id'      => $categoryId,
                'synopsis'         => $synopsis,
                'cover_image'      => $coverImage,
                'status'           => 'Available',
                'copy_number'      => $i,
                'copyCount'        => $copies,
            ];
        }
    }

    $pdo->commit();

    echo json_encode([
        'ok'         => true,
        'success'    => true,
        'book_id'    => $bookId,
        'isNewTitle' => $isNewTitle,
        'qrs'        => $qrs,
        'copies'     => $createdCopies,
    ], JSON_UNESCAPED_UNICODE);

} catch (Throwable $e) {
    if (isset($pdo) && $pdo->inTransaction()) {
        $pdo->rollBack();
    }
    http_response_code(500);
    echo json_encode([
        'ok'      => false,
        'success' => false,
        'message' => 'Failed to save book: ' . $e->getMessage(),
    ]);
}
