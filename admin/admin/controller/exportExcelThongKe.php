<?php
declare(strict_types=1);
ini_set('display_errors', '0');
require_once __DIR__ . '/../../model/connectDB.php';
require_once __DIR__ . '/../../model/thongke.php';
require_once __DIR__ . '/../../model/phanquyen.php';

try {
    session_start();
    if (($_SESSION['loggedin'] ?? false) !== true || empty($_SESSION['idnhanvien'])) {
        http_response_code(401);
        die('Vui lòng đăng nhập quản trị.');
    }
    $permissions = getQuyenByName($_SESSION['quyen'] ?? '');
    if (empty($permissions['QLThongke'])) {
        http_response_code(403);
        die('Bạn không có quyền xem thống kê.');
    }
    session_write_close();

    $startDate = $_GET['start-date'] ?? $_POST['start-date'] ?? '';
    $endDate = $_GET['end-date'] ?? $_POST['end-date'] ?? '';
    $topKhRaw = $_GET['top-kh'] ?? $_POST['top-kh'] ?? null;
    $topKh = ($topKhRaw !== null && $topKhRaw !== '' && is_numeric($topKhRaw)) ? (int)$topKhRaw : null;
    $sortOrder = strtoupper((string)($_GET['sort-order'] ?? $_POST['sort-order'] ?? 'DESC')) === 'ASC' ? 'ASC' : 'DESC';

    if (empty($startDate) || empty($endDate)) {
        die('Vui lòng chọn ngày bắt đầu và ngày kết thúc.');
    }

    $res = getStatistics($startDate, $endDate, $topKh, $sortOrder);
    if (($res['status'] ?? '') !== 'success') {
        die($res['message'] ?? 'Không thể lấy dữ liệu thống kê.');
    }

    $data = $res['data'] ?? [];

    $cleanStart = preg_replace('/[^0-9]/', '', $startDate);
    $cleanEnd = preg_replace('/[^0-9]/', '', $endDate);
    $fileName = "Thong_Ke_Doanh_Thu_{$cleanStart}_den_{$cleanEnd}.csv";

    header('Content-Type: text/csv; charset=UTF-8');
    header('Content-Disposition: attachment; filename="' . $fileName . '"');
    header('Pragma: no-cache');
    header('Expires: 0');

    // Xuất UTF-8 BOM để Excel hiển thị tiếng Việt có dấu chuẩn xác
    echo "\xEF\xBB\xBF";

    $output = fopen('php://output', 'w');

    // Tiêu đề báo cáo
    fputcsv($output, ['BÁO CÁO THỐNG KÊ DOANH THU THEO KHÁCH HÀNG']);
    fputcsv($output, ["Thời gian: Từ ngày {$startDate} đến ngày {$endDate}"]);
    fputcsv($output, ['Ngày xuất file: ' . date('d/m/Y H:i:s')]);
    fputcsv($output, ["Bộ lọc: Top " . ($topKh ?: 'Tất cả') . " khách hàng | Sắp xếp: " . ($sortOrder === 'ASC' ? 'Tăng dần' : 'Giảm dần')]);
    fputcsv($output, []); // Dòng trống

    // Header cột
    fputcsv($output, ['STT', 'Mã Khách Hàng', 'Tên Khách Hàng', 'Danh Sách Mã Đơn Hàng', 'Tổng Số Đơn Hàng', 'Tổng Tiền Mua (VNĐ)']);

    $totalOrders = 0;
    $totalRevenue = 0;
    $stt = 1;

    foreach ($data as $item) {
        $orders = is_array($item['ds_don_hang'] ?? null) ? $item['ds_don_hang'] : [];
        $orderCount = count($orders);
        $orderListStr = implode(', ', array_map(fn($id) => '#' . $id, $orders));
        $revenue = (float)($item['tong_mua'] ?? 0);

        $totalOrders += $orderCount;
        $totalRevenue += $revenue;

        fputcsv($output, [
            $stt++,
            !empty($item['idkhachhang']) ? 'KH' . str_pad((string)$item['idkhachhang'], 3, '0', STR_PAD_LEFT) : '',
            $item['ten'] ?? '',
            $orderListStr,
            $orderCount,
            number_format($revenue, 0, ',', '.')
        ]);
    }

    // Dòng tổng cộng
    fputcsv($output, ['TỔNG CỘNG', '', '', '', $totalOrders, number_format($totalRevenue, 0, ',', '.')]);

    fclose($output);
    exit();

} catch (Throwable $e) {
    http_response_code(500);
    error_log('ExportExcel: ' . $e->getMessage());
    echo 'Đã có lỗi xảy ra khi xuất dữ liệu.';
}
