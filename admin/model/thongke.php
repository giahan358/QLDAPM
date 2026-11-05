<?php
function getStatistics($start_date,$end_date,$top_kh=null,$sort_order='DESC') {
    $conn=connectdb();
    try {
        $order=strtoupper($sort_order)==='ASC'?'ASC':'DESC';
        $sql="SELECT khachhang.ten,GROUP_CONCAT(hoadon.idhoadon ORDER BY hoadon.idhoadon) AS ds_don_hang,SUM(hoadon.tongtien) AS tong_mua,hoadon.idkhachhang
            FROM hoadon JOIN khachhang ON hoadon.idkhachhang=khachhang.idkhachhang
            WHERE hoadon.ngayxuat BETWEEN :start_date AND :end_date AND hoadon.trangthai IN (1,2)
            GROUP BY hoadon.idkhachhang,khachhang.ten ORDER BY tong_mua $order";
        if($top_kh!==null)$sql.=' LIMIT '.max(1,(int)$top_kh);
        $stmt=$conn->prepare($sql);$stmt->execute(['start_date'=>$start_date,'end_date'=>$end_date]);
        $data=[];
        foreach($stmt->fetchAll(PDO::FETCH_ASSOC) as $row)$data[]=['idkhachhang'=>$row['idkhachhang'],'ten'=>$row['ten'],'tong_mua'=>$row['tong_mua'],'ds_don_hang'=>explode(',',$row['ds_don_hang'])];
        return ['status'=>'success','data'=>$data];
    }catch(PDOException $e){error_log('Statistics: '.get_class($e));return ['status'=>'error','message'=>'Không tải được thống kê.'];}
}
