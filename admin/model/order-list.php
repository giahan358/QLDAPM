<?php
declare(strict_types=1);
/** One paginated order list: invoices plus online checkouts that have no invoice yet. */
function unifiedOrderList(PDO $db,array $filters,int $page,int $limit=7): array {
    $union="SELECT h.idhoadon,h.idkhachhang,h.idnhanvien,h.iddiachi,CONVERT(h.phuongthuctt USING utf8mb4) COLLATE utf8mb4_unicode_ci AS phuongthuctt,h.ngayxuat,h.tongtien,h.trangthai,CONVERT(h.trangthai_thanhtoan USING utf8mb4) COLLATE utf8mb4_unicode_ci AS trangthai_thanhtoan,a.thanhpho,c.id AS checkout_id,c.created_at AS checkout_created_at,'invoice' AS row_type
        FROM hoadon h LEFT JOIN thongtinnhanhang a ON a.iddiachi=h.iddiachi LEFT JOIN checkout_sessions c ON c.invoice_id=h.idhoadon
        UNION ALL
        SELECT NULL,c.customer_id,NULL,c.address_id,CONVERT('VNPAY' USING utf8mb4) COLLATE utf8mb4_unicode_ci,DATE(c.created_at),c.amount,NULL,CONVERT(c.status USING utf8mb4) COLLATE utf8mb4_unicode_ci,a.thanhpho,c.id,c.created_at,'checkout'
        FROM checkout_sessions c LEFT JOIN thongtinnhanhang a ON a.iddiachi=c.address_id WHERE c.method='vnpay' AND c.invoice_id IS NULL";
    $where=[];$params=[];
    if(($filters['search'] ?? '')!==''){
        $where[]="(CAST(o.idhoadon AS CHAR) LIKE ? OR CONCAT('TT-',o.checkout_id) LIKE ?)";
        $params[]='%'.$filters['search'].'%';$params[]='%'.$filters['search'].'%';
    }
    foreach(['startDate'=>'>=','endDate'=>'<='] as $key=>$op)if(($filters[$key] ?? '')!==''){$where[]="o.ngayxuat $op ?";$params[]=$filters[$key];}
    if(($filters['city'] ?? '')!==''){$where[]='o.thanhpho LIKE ?';$params[]='%'.$filters['city'].'%';}
    if(($filters['status'] ?? '')!==''){
        if($filters['status']==='unpaid')$where[]="o.row_type='checkout'";
        else{$where[]='o.trangthai=?';$params[]=(int)$filters['status'];}
    }
    $sql=' FROM ('.$union.') o'.($where?' WHERE '.implode(' AND ',$where):'');
    $q=$db->prepare('SELECT COUNT(*)'.$sql);$q->execute($params);$total=(int)$q->fetchColumn();
    $pages=(int)ceil($total/$limit);$page=max(1,min($page,max(1,$pages)));$offset=($page-1)*$limit;
    $q=$db->prepare('SELECT o.*'.$sql." ORDER BY COALESCE(o.checkout_created_at,o.ngayxuat) DESC,o.idhoadon DESC,o.checkout_id DESC LIMIT $limit OFFSET $offset");$q->execute($params);$rows=$q->fetchAll(PDO::FETCH_ASSOC);
    $details=$db->prepare('SELECT c.status AS cancellation_status,c.reason AS cancellation_reason,c.decision_note,r.status AS refund_status,r.amount AS refund_amount,r.response_code,r.staff_id AS refund_staff_id,rn.ten AS refund_staff_name,rn.sodienthoai AS refund_staff_phone,r.refund_note,r.refunded_at FROM hoadon h LEFT JOIN order_cancel_requests c ON c.order_id=h.idhoadon LEFT JOIN order_refunds r ON r.order_id=h.idhoadon LEFT JOIN nhanvien rn ON rn.idnhanvien=r.staff_id WHERE h.idhoadon=?');
    $attempts=$db->prepare('SELECT attempt_no,txn_ref,status,response_code,transaction_status,created_at FROM checkout_payment_attempts WHERE checkout_id=? ORDER BY attempt_no DESC');
    foreach($rows as &$row){
        if($row['idhoadon']){$details->execute([$row['idhoadon']]);$row=array_merge($row,$details->fetch(PDO::FETCH_ASSOC) ?: []);}
        $attempts->execute([$row['checkout_id']]);$row['payment_attempts']=$attempts->fetchAll(PDO::FETCH_ASSOC);
    }unset($row);
    return ['data'=>$rows,'currentPage'=>$page,'totalPages'=>$pages];
}
