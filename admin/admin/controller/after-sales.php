<?php
declare(strict_types=1);
ini_set('display_errors','0');
require_once __DIR__.'/../../model/connectDB.php';
require_once __DIR__.'/../../model/phanquyen.php';
require_once dirname(__DIR__,3).'/payment/private/bootstrap.php';
require_once dirname(__DIR__,3).'/payment/private/AfterSales.php';
header('Content-Type: application/json; charset=utf-8');header('Cache-Control: no-store');
try{
    session_start();$staff=(int)($_SESSION['idnhanvien'] ?? 0);
    if(($_SESSION['loggedin'] ?? false)!==true || !$staff){http_response_code(401);throw new DomainException('Vui lòng đăng nhập quản trị.');}
    $permissions=getQuyenByName($_SESSION['quyen'] ?? '');
    if(empty($permissions['QLDonHang'])){http_response_code(403);throw new DomainException('Bạn không có quyền quản lý đơn hàng.');}
    $action=$_GET['action'] ?? '';$db=connectdb();$db->exec("SET time_zone='+07:00'");
    if($action==='overview' && $_SERVER['REQUEST_METHOD']==='GET'){
        $payments=$db->query("SELECT c.id,c.customer_id,c.invoice_id,c.amount,c.status,c.created_at,p.attempt_no,p.txn_ref,p.response_code,p.transaction_status,r.status AS refund_status FROM checkout_sessions c JOIN checkout_payment_attempts p ON p.checkout_id=c.id AND p.attempt_no=(SELECT MAX(a.attempt_no) FROM checkout_payment_attempts a WHERE a.checkout_id=c.id) LEFT JOIN order_refunds r ON r.order_id=c.invoice_id WHERE c.method='vnpay' ORDER BY c.id DESC LIMIT 100")->fetchAll(PDO::FETCH_ASSOC);
        $reviews=$db->query("SELECT r.id,r.order_id,r.book_id,r.rating,r.comment,r.created_at,k.ten AS customer_name,s.tensach FROM product_reviews r JOIN khachhang k ON k.idkhachhang=r.customer_id JOIN sach s ON s.idsach=r.book_id ORDER BY r.id DESC LIMIT 100")->fetchAll(PDO::FETCH_ASSOC);
        $images=$db->prepare('SELECT filename FROM product_review_images WHERE review_id=?');
        foreach($reviews as &$review){$images->execute([$review['id']]);$review['images']=$images->fetchAll(PDO::FETCH_COLUMN);}unset($review);
        echo json_encode(['status'=>'success','payments'=>$payments,'reviews'=>$reviews],JSON_UNESCAPED_UNICODE);exit;
    }
    if($action==='list' && $_SERVER['REQUEST_METHOD']==='GET'){
        $q=$db->query('SELECT c.order_id,c.status,c.reason,c.decision_note,c.created_at,h.trangthai,h.trangthai_thanhtoan,r.status AS refund_status,r.amount AS refund_amount,r.response_code,r.transaction_status FROM order_cancel_requests c JOIN hoadon h ON h.idhoadon=c.order_id LEFT JOIN order_refunds r ON r.order_id=c.order_id ORDER BY (c.status=\'PENDING\') DESC,c.created_at DESC LIMIT 100');
        echo json_encode(['status'=>'success','data'=>$q->fetchAll(PDO::FETCH_ASSOC)],JSON_UNESCAPED_UNICODE);exit;
    }
    if($action==='refund-export' && $_SERVER['REQUEST_METHOD']==='GET'){
        $q=$db->query("SELECT r.id AS refund_id,r.order_id,r.amount,r.status AS refund_status,r.staff_id,r.refund_note,r.created_at AS refund_created_at,h.ngayxuat,k.ten AS customer_name,k.sodienthoai AS customer_phone,nv.ten AS staff_name,nv.sodienthoai AS staff_phone
            FROM order_refunds r
            JOIN hoadon h ON h.idhoadon=r.order_id
            LEFT JOIN khachhang k ON k.idkhachhang=h.idkhachhang
            LEFT JOIN nhanvien nv ON nv.idnhanvien=r.staff_id
            WHERE r.status='QUEUED'
            ORDER BY r.staff_id IS NULL, r.staff_id ASC, r.created_at ASC");
        echo json_encode(['status'=>'success','data'=>$q->fetchAll(PDO::FETCH_ASSOC)],JSON_UNESCAPED_UNICODE);exit;
    }
    if($_SERVER['REQUEST_METHOD']!=='POST'){http_response_code(405);throw new DomainException('Chỉ chấp nhận POST.');}
    $token=$_POST['csrf_token'] ?? '';
    if(!is_string($token) || empty($_SESSION['order_admin_csrf']) || !hash_equals($_SESSION['order_admin_csrf'],$token)){http_response_code(403);throw new DomainException('Phiên hết hạn. Vui lòng tải lại trang.');}
    session_write_close();$id=filter_var($_POST['order_id'] ?? null,FILTER_VALIDATE_INT);
    if(!$id)throw new DomainException('Mã đơn không hợp lệ.');
    if(in_array($action,['approve','reject'],true)){
        $note=$_POST['note'] ?? '';if(!is_string($note) || trim($note)==='')throw new DomainException('Vui lòng nhập lý do duyệt hoặc từ chối hủy.');
        $result=(new AfterSales($db))->decide($id,$staff,$action==='approve',$note);
        echo json_encode(['status'=>'success','message'=>$result['cancel_status']==='APPROVED'?'Đã duyệt hủy đơn. Nếu đơn đã thanh toán VNPAY, đơn sẽ chuyển sang chờ hoàn tiền thủ công.':'Yêu cầu hủy đã được xử lý.'],JSON_UNESCAPED_UNICODE);exit;
    }
    if($action==='confirm-refund'){
        $note=$_POST['note'] ?? '';
        if(!is_string($note))throw new DomainException('Ghi chú không hợp lệ.');
        $res=(new AfterSales($db))->confirmManualRefund($id,$staff,$note);
        $msg=!empty($res['already_done'])?'Đơn hàng này đã được xác nhận hoàn tiền trước đó.':'Đã xác nhận hoàn tiền thành công và lưu thông tin nhân viên chịu trách nhiệm.';
        echo json_encode(['status'=>'success','message'=>$msg],JSON_UNESCAPED_UNICODE);exit;
    }
    throw new DomainException('Thao tác không hợp lệ.');
}catch(DomainException $e){echo json_encode(['status'=>'error','message'=>$e->getMessage()],JSON_UNESCAPED_UNICODE);}
catch(Throwable $e){error_log('UniBook admin after-sales: '.get_class($e));http_response_code(500);echo json_encode(['status'=>'error','message'=>'Chưa xác nhận được kết quả. Vui lòng kiểm tra trạng thái trước khi thao tác tiếp.'],JSON_UNESCAPED_UNICODE);}
