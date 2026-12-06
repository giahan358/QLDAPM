<?php
declare(strict_types=1);
ini_set('display_errors','0');
require_once __DIR__.'/../../model/connectDB.php';
require_once dirname(__DIR__,3).'/payment/private/bootstrap.php';
require_once dirname(__DIR__,3).'/payment/private/AfterSales.php';
require_once dirname(__DIR__,3).'/payment/private/Reviews.php';
header('Content-Type: application/json; charset=utf-8');header('Cache-Control: no-store');
try{
    session_start();$customer=(int)($_SESSION['idkhachhang'] ?? 0);
    if(!$customer){http_response_code(401);throw new DomainException('Vui lòng đăng nhập.');}
    $action=$_GET['action'] ?? '';$db=connectdb();
    if($action==='review-products' && $_SERVER['REQUEST_METHOD']==='GET'){
        $id=filter_var($_GET['order_id'] ?? null,FILTER_VALIDATE_INT);if(!$id)throw new DomainException('Mã đơn không hợp lệ.');
        echo json_encode(['status'=>'success','data'=>(new Reviews($db))->products($id,$customer)],JSON_UNESCAPED_UNICODE);exit;
    }
    if($_SERVER['REQUEST_METHOD']!=='POST'){http_response_code(405);throw new DomainException('Chỉ chấp nhận POST.');}
    $token=$_POST['csrf_token'] ?? '';
    if(!is_string($token) || empty($_SESSION['payment_csrf']) || !hash_equals($_SESSION['payment_csrf'],$token)){http_response_code(403);throw new DomainException('Phiên hết hạn. Vui lòng tải lại trang.');}
    session_write_close();$id=filter_var($_POST['order_id'] ?? null,FILTER_VALIDATE_INT);
    if(!$id)throw new DomainException('Mã đơn không hợp lệ.');
    if($action==='cancel'){
        $reason=$_POST['reason'] ?? '';if(!is_string($reason))throw new DomainException('Lý do không hợp lệ.');
        $service=new AfterSales($db);$result=$service->requestCancel($id,$customer,$reason);
        $message=['APPROVED'=>'Đã hủy đơn. Nếu đã thanh toán VNPAY, vui lòng xem hướng dẫn liên hệ hoàn tiền trong Lịch sử mua hàng.','PENDING'=>'Đã gửi yêu cầu hủy. Vui lòng chờ cửa hàng xét duyệt.','REJECTED'=>'Cửa hàng đã từ chối yêu cầu hủy đơn này.'][$result['cancel_status']];
        echo json_encode(['status'=>'success','message'=>$message],JSON_UNESCAPED_UNICODE);exit;
    }
    if($action==='review'){
        $book=filter_var($_POST['book_id'] ?? null,FILTER_VALIDATE_INT);$rating=filter_var($_POST['rating'] ?? null,FILTER_VALIDATE_INT);$comment=$_POST['comment'] ?? '';
        if(!$book || !$rating || !is_string($comment))throw new DomainException('Vui lòng nhập đầy đủ nội dung đánh giá.');
        (new Reviews($db))->create($customer,$id,$book,$rating,$comment,$_FILES['images'] ?? []);
        echo json_encode(['status'=>'success','message'=>'Cảm ơn bạn đã đánh giá sản phẩm.'],JSON_UNESCAPED_UNICODE);exit;
    }
    http_response_code(404);throw new DomainException('Không tìm thấy thao tác.');
}catch(DomainException $e){echo json_encode(['status'=>'error','message'=>$e->getMessage()],JSON_UNESCAPED_UNICODE);}
catch(Throwable $e){error_log('UniBook after-sales: '.get_class($e));http_response_code(500);echo json_encode(['status'=>'error','message'=>'Không thể xử lý yêu cầu. Vui lòng thử lại.'],JSON_UNESCAPED_UNICODE);}
