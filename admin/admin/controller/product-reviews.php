<?php
declare(strict_types=1);
ini_set('display_errors','0');
require_once __DIR__.'/../../model/connectDB.php';
require_once __DIR__.'/../../model/phanquyen.php';
header('Content-Type: application/json; charset=utf-8');header('Cache-Control: no-store');
try{
 session_start();
 if(($_SESSION['loggedin'] ?? false)!==true || empty($_SESSION['idnhanvien'])){http_response_code(401);throw new DomainException('Vui lòng đăng nhập quản trị.');}
 $permissions=getQuyenByName($_SESSION['quyen'] ?? '');
 if(empty($permissions['QLSanPham'])){http_response_code(403);throw new DomainException('Bạn không có quyền quản lý sản phẩm.');}
 session_write_close();
 $book=filter_var($_GET['book_id'] ?? null,FILTER_VALIDATE_INT);$page=max(1,(int)($_GET['page'] ?? 1));
 if(!$book || $book<1 || $page>10000)throw new DomainException('Sản phẩm hoặc trang không hợp lệ.');
 $db=connectdb();$q=$db->prepare('SELECT COUNT(*) AS total,ROUND(AVG(rating),1) AS average FROM product_reviews WHERE book_id=?');$q->execute([$book]);$summary=$q->fetch(PDO::FETCH_ASSOC);
 $offset=($page-1)*10;
 $q=$db->prepare("SELECT r.id,r.order_id,r.rating,r.comment,r.created_at,k.ten AS customer_name FROM product_reviews r JOIN khachhang k ON k.idkhachhang=r.customer_id WHERE r.book_id=? ORDER BY r.id DESC LIMIT 10 OFFSET $offset");$q->execute([$book]);$reviews=$q->fetchAll(PDO::FETCH_ASSOC);
 $images=$db->prepare('SELECT filename FROM product_review_images WHERE review_id=? ORDER BY id');
 foreach($reviews as &$review){$images->execute([$review['id']]);$review['images']=$images->fetchAll(PDO::FETCH_COLUMN);}unset($review);
 echo json_encode(['status'=>'success','data'=>$reviews,'total'=>(int)$summary['total'],'average'=>$summary['average'],'page'=>$page],JSON_UNESCAPED_UNICODE|JSON_THROW_ON_ERROR);
}catch(DomainException $e){echo json_encode(['status'=>'error','message'=>$e->getMessage()],JSON_UNESCAPED_UNICODE);}
catch(Throwable $e){http_response_code(500);error_log('Admin reviews: '.get_class($e));echo json_encode(['status'=>'error','message'=>'Không tải được đánh giá.'],JSON_UNESCAPED_UNICODE);}
