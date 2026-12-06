<?php
declare(strict_types=1);
ini_set('display_errors','0');
require_once __DIR__.'/../../model/connectDB.php';
require_once __DIR__.'/../../model/order-list.php';
require_once __DIR__.'/../../model/phanquyen.php';
header('Content-Type: application/json; charset=utf-8');header('Cache-Control: no-store');
try{
    session_start();
    if(($_SESSION['loggedin'] ?? false)!==true || empty($_SESSION['idnhanvien'])){http_response_code(401);throw new DomainException('Vui lòng đăng nhập quản trị.');}
    $permissions=getQuyenByName($_SESSION['quyen'] ?? '');
    if(empty($permissions['QLDonHang'])){http_response_code(403);throw new DomainException('Bạn không có quyền quản lý đơn hàng.');}
    session_write_close();
    $filters=[];
    foreach(['search','startDate','endDate','city','status'] as $key){
        if(isset($_GET[$key]) && !is_string($_GET[$key]))throw new DomainException('Bộ lọc không hợp lệ.');
        $filters[$key]=trim($_GET[$key] ?? '');
    }
    echo json_encode(unifiedOrderList(connectdb(),$filters,max(1,(int)($_GET['page'] ?? 1))),JSON_UNESCAPED_UNICODE|JSON_THROW_ON_ERROR);
}catch(DomainException $e){echo json_encode(['status'=>'error','message'=>$e->getMessage()],JSON_UNESCAPED_UNICODE);}
catch(Throwable $e){http_response_code(500);error_log('Order list: '.get_class($e));echo json_encode(['status'=>'error','message'=>'Không tải được đơn hàng.'],JSON_UNESCAPED_UNICODE);}
