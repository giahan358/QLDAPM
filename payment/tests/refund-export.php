<?php
declare(strict_types=1);
require dirname(__DIR__,2).'/admin/model/refund-export.php';
$db=new PDO('sqlite::memory:',null,null,[PDO::ATTR_ERRMODE=>PDO::ERRMODE_EXCEPTION]);
$db->exec("CREATE TABLE order_refunds(id INTEGER,order_id INTEGER,amount INTEGER,status TEXT,staff_id INTEGER,refund_note TEXT,refunded_at TEXT,created_at TEXT);
CREATE TABLE hoadon(idhoadon INTEGER,ngayxuat TEXT,idkhachhang INTEGER);
CREATE TABLE khachhang(idkhachhang INTEGER,ten TEXT,sodienthoai TEXT);
CREATE TABLE nhanvien(idnhanvien INTEGER,ten TEXT,sodienthoai TEXT);
CREATE TABLE order_cancel_requests(order_id INTEGER,status TEXT,staff_id INTEGER,decided_at TEXT,decision_note TEXT);
INSERT INTO nhanvien VALUES(1,'Approver','0901'),(2,'Completer','0902');
INSERT INTO hoadon VALUES(70,'2026-12-06',1),(71,'2026-12-06',1),(72,'2026-12-06',1);
INSERT INTO khachhang VALUES(1,'Test customer','0989');
INSERT INTO order_cancel_requests VALUES(70,'APPROVED',1,'2026-12-06 17:00:00','Approved'),(71,'APPROVED',1,'2026-12-06 17:01:00','Approved');
INSERT INTO order_refunds VALUES(1,70,405000,'SUCCEEDED',2,'Completed','2026-12-06 18:00:00','2026-12-06 17:00:00'),(2,71,45000,'QUEUED',1,NULL,NULL,'2026-12-06 17:01:00'),(3,72,1000,'REJECTED',1,NULL,NULL,'2026-12-06 17:02:00');");
$now=new DateTimeImmutable('2026-12-07 01:30:00',new DateTimeZone('Asia/Ho_Chi_Minh'));
$rows=getRefundExportRows($db,$now);
if(count($rows)!==2 || $rows[0]['approved_staff_id']!=1 || $rows[0]['staff_id']!=2 || $rows[0]['approved_staff_name']!=='Approver' || $rows[0]['staff_name']!=='Completer')throw new RuntimeException('Refund export query lost staff history');
if($rows[0]['approved_at']!=='2026-12-06 17:00:00' || $rows[0]['refunded_at']!=='2026-12-06 18:00:00')throw new RuntimeException('Incorrect dates');
$db->exec("UPDATE order_refunds SET status='SUCCEEDED',refunded_at='2026-12-07 01:30:00' WHERE order_id=71");
if(count(getRefundExportRows($db,$now))!==2)throw new RuntimeException('Completed refunds disappeared');

$db->exec("INSERT INTO hoadon VALUES(73,'2026-12-06',1),(74,'2026-01-01',1),(75,'2026-01-01',1),(76,'2026-12-06',1),(77,'2026-12-06',1),(78,'2026-12-06',1);
INSERT INTO order_refunds VALUES
(4,73,1000,'SUCCEEDED',2,NULL,'2026-11-30 01:29:59','2026-12-06 17:00:00'),
(5,74,2000,'SUCCEEDED',2,NULL,'2026-11-30 01:30:00','2026-01-01 17:00:00'),
(6,75,3000,'QUEUED',1,NULL,NULL,'2026-01-01 17:00:00'),
(7,76,4000,'SUCCEEDED',2,NULL,NULL,'2026-12-06 17:00:00'),
(8,77,5000,'SUCCEEDED',2,NULL,'2026-12-07 01:30:01','2026-12-06 17:00:00'),
(9,78,6000,'SUCCEEDED',2,NULL,'2026-12-07 01:30:00','2026-12-06 17:00:00');");
$rows=getRefundExportRows($db,$now);
$ids=array_map('intval',array_column($rows,'order_id'));sort($ids);
if($ids!==[70,71,74,75,78])throw new RuntimeException('Seven-day filter must use refund date, keep old pending refunds, and exclude missing/future refund dates');
if((int)$db->query('SELECT COUNT(*) FROM order_refunds')->fetchColumn()!==9)throw new RuntimeException('Export must not delete records');
if(getRefundExportRows($db,$now->setTimezone(new DateTimeZone('UTC')))!==$rows)throw new RuntimeException('Export must use Vietnam timezone');
echo "PASS refund export SQL: both states, different employees, separate dates, no row duplication; isolated SQLite only.\n";
