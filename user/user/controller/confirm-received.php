<?php
declare(strict_types=1);
ini_set('display_errors','0');
require_once __DIR__.'/../../model/connectDB.php';
require_once dirname(__DIR__,3).'/payment/private/OrderReceipt.php';
header('Content-Type: application/json; charset=utf-8');
header('Cache-Control: no-store');
try {
    if ($_SERVER['REQUEST_METHOD']!=='POST') { http_response_code(405);throw new DomainException('Chỉ chấp nhận POST.'); }
    session_start();
    $customer=(int)($_SESSION['idkhachhang'] ?? 0);
    if (!$customer) { http_response_code(401);throw new DomainException('Vui lòng đăng nhập.'); }
    $token=$_POST['csrf_token'] ?? '';
    if (!is_string($token) || empty($_SESSION['payment_csrf']) || !hash_equals($_SESSION['payment_csrf'],$token)) { http_response_code(403);throw new DomainException('Phiên hết hạn. Vui lòng tải lại trang.'); }
    $id=filter_var($_POST['idhoadon'] ?? null,FILTER_VALIDATE_INT);
    if (!$id) throw new DomainException('Mã đơn không hợp lệ.');
    session_write_close();
    OrderReceipt::transition(connectdb(),$id,2,null,$customer);
    echo json_encode(['status'=>'success','message'=>'Đã xác nhận nhận hàng.'],JSON_UNESCAPED_UNICODE);
} catch (DomainException $e) {
    echo json_encode(['status'=>'error','message'=>$e->getMessage()],JSON_UNESCAPED_UNICODE);
} catch (Throwable $e) {
    error_log('UniBook receipt failed: '.get_class($e));http_response_code(500);
    echo json_encode(['status'=>'error','message'=>'Chưa thể xác nhận nhận hàng. Vui lòng thử lại.'],JSON_UNESCAPED_UNICODE);
}
