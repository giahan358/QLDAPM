<?php
declare(strict_types=1);
ini_set('display_errors','0');
require_once __DIR__.'/../../model/connectDB.php';
require_once dirname(__DIR__,3).'/payment/private/Reviews.php';
header('Content-Type: application/json; charset=utf-8');
try{
    $book=filter_var($_GET['book_id'] ?? null,FILTER_VALIDATE_INT);$page=filter_var($_GET['page'] ?? 1,FILTER_VALIDATE_INT);
    if(!$book || $book<1)throw new DomainException('Mã sách không hợp lệ.');
    echo json_encode(['status'=>'success','data'=>(new Reviews(connectdb()))->listing($book,$page?:1)],JSON_UNESCAPED_UNICODE|JSON_THROW_ON_ERROR);
}catch(Throwable $e){http_response_code(400);echo '{"status":"error","message":"Không tải được đánh giá."}';}
