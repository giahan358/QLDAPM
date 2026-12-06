<?php
declare(strict_types=1);
require_once '../../model/connectDB.php';
require_once '../../model/phieunhap.php';

header('Content-type: application/json; charset=utf-8');

$isExportAll = isset($_GET['all']) || isset($_GET['export']);
$singleId = isset($_GET['idphieunhap']) ? (int)$_GET['idphieunhap'] : null;
$startDate = !empty($_GET['start']) ? $_GET['start'] : null;
$endDate = !empty($_GET['end']) ? $_GET['end'] : null;
$keyword = isset($_GET['search']) ? trim($_GET['search']) : null;

// Nếu yêu cầu lấy chi tiết 1 phiếu nhập để xuất Excel
if ($singleId !== null && $singleId > 0) {
    $receipt = getDataPhieuNhapTheoID($singleId);
    $items = getDataChiTietPhieuNhapTheoID($singleId);
    echo json_encode([
        'status' => 'success',
        'receipt' => $receipt,
        'items' => $items
    ], JSON_UNESCAPED_UNICODE);
    exit;
}

// Nếu yêu cầu xuất toàn bộ theo bộ lọc
if ($isExportAll) {
    $allData = getAllPhieuNhapFiltered($keyword, $startDate, $endDate);
    echo json_encode([
        'status' => 'success',
        'data' => $allData,
        'total' => count($allData)
    ], JSON_UNESCAPED_UNICODE);
    exit;
}

// Phân trang mặc định
$page = isset($_GET['page']) ? (int)$_GET['page'] : 1;
if ($page < 1) $page = 1;
$limit = 7;

if (!empty($keyword)) {
    $result = searchPhieuNhap($keyword, $page, $limit);
} elseif (!empty($startDate) || !empty($endDate)) {
    $result = getDataPhieuNhapTheoKhoangThoiGian($page, $limit, $startDate, $endDate);
} else {
    $result = getDataPhieuNhap($page, $limit);
}

echo json_encode([
    'status' => 'success',
    'data' => $result['data'],
    'currentPage' => $result['currentPage'],
    'totalPages' => $result['totalPages']
], JSON_UNESCAPED_UNICODE);
exit;
?>
