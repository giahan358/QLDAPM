<?php
declare(strict_types=1);
ini_set('display_errors','0');
require_once __DIR__.'/../../model/connectDB.php';
require_once __DIR__.'/../../model/thongke.php';
require_once __DIR__.'/../../model/phanquyen.php';
header('Content-Type: application/json; charset=utf-8');header('Cache-Control: no-store');
try{
 session_start();
 if(($_SESSION['loggedin'] ?? false)!==true || empty($_SESSION['idnhanvien'])){http_response_code(401);throw new DomainException('Vui lòng đăng nhập quản trị.');}
 $permissions=getQuyenByName($_SESSION['quyen'] ?? '');
 if(empty($permissions['QLThongke'])){http_response_code(403);throw new DomainException('Bạn không có quyền xem thống kê.');}
 session_write_close();
 if($_SERVER['REQUEST_METHOD']!=='POST'){http_response_code(405);throw new DomainException('Chỉ chấp nhận POST.');}
 foreach(['start-date','end-date','top-kh','sort-order'] as $key)if(isset($_POST[$key]) && !is_string($_POST[$key]))throw new DomainException('Bộ lọc không hợp lệ.');
 $topKh = (isset($_POST['top-kh']) && $_POST['top-kh'] !== '' && is_numeric($_POST['top-kh'])) ? (int)$_POST['top-kh'] : null;
 $sortOrder = (isset($_POST['sort-order']) && strtoupper((string)$_POST['sort-order']) === 'ASC') ? 'ASC' : 'DESC';
 echo json_encode(getStatistics($_POST['start-date'] ?? '',$_POST['end-date'] ?? '',$topKh,$sortOrder),JSON_UNESCAPED_UNICODE|JSON_THROW_ON_ERROR);
}catch(DomainException $e){echo json_encode(['status'=>'error','message'=>$e->getMessage()],JSON_UNESCAPED_UNICODE);}
catch(Throwable $e){http_response_code(500);error_log('Statistics: '.get_class($e));echo json_encode(['status'=>'error','message'=>'Không tải được thống kê. Vui lòng thử lại.'],JSON_UNESCAPED_UNICODE);}
