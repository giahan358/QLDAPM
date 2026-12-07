<?php
declare(strict_types=1);

/** Keep the cancellation approver separate from the employee confirming the refund. */
function getRefundExportRows(PDO $db, ?DateTimeImmutable $now = null): array {
    $now = ($now ?? new DateTimeImmutable('now'))->setTimezone(new DateTimeZone('Asia/Ho_Chi_Minh'));
    $from = $now->modify('-7 days');
    $query = $db->prepare("SELECT r.id AS refund_id,r.order_id,r.amount,r.status AS refund_status,
        r.staff_id,r.refund_note,r.refunded_at,r.created_at AS refund_created_at,
        h.ngayxuat,h.idkhachhang AS customer_id,k.ten AS customer_name,k.sodienthoai AS customer_phone,
        nv.ten AS staff_name,nv.sodienthoai AS staff_phone,
        c.staff_id AS approved_staff_id,c.decided_at AS approved_at,c.decision_note,
        approver.ten AS approved_staff_name,approver.sodienthoai AS approved_staff_phone
        FROM order_refunds r
        JOIN hoadon h ON h.idhoadon=r.order_id
        LEFT JOIN khachhang k ON k.idkhachhang=h.idkhachhang
        LEFT JOIN order_cancel_requests c ON c.order_id=r.order_id AND c.status='APPROVED'
        LEFT JOIN nhanvien nv ON nv.idnhanvien=r.staff_id
        LEFT JOIN nhanvien approver ON approver.idnhanvien=c.staff_id
        WHERE r.status='QUEUED'
           OR (r.status='SUCCEEDED' AND r.refunded_at >= ? AND r.refunded_at <= ?)
        ORDER BY r.created_at ASC,r.id ASC");
    $query->execute([$from->format('Y-m-d H:i:s'), $now->format('Y-m-d H:i:s')]);
    return $query->fetchAll(PDO::FETCH_ASSOC);
}
