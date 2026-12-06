<?php
    include_once '../../model/connectDB.php';
    include_once '../../model/banner.php';

    $bannerId = isset($_GET['idbanner']) ? (int)$_GET['idbanner'] : 0;

    if ($bannerId) {
        if (lockBannerById($bannerId)) {
            echo "<script>alert('Đã khóa banner thành công! Banner sẽ không hiển thị trên trang người dùng.'); window.location.href = '../controller/index.php?pg=cuahang&tabId=tab15';</script>";
        } else {
            echo "<script>alert('Khóa banner thất bại! Vui lòng thử lại.'); window.location.href = '../controller/index.php?pg=cuahang&tabId=tab15';</script>";
        }
    } else {
        echo "<script>alert('Không tìm thấy banner!'); window.location.href = '../controller/index.php?pg=cuahang&tabId=tab15';</script>";
    }
?>
