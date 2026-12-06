<?php
    include_once '../../model/connectDB.php';
    include_once '../../model/banner.php';

    $bannerId = isset($_GET['idbanner']) ? (int)$_GET['idbanner'] : 0;

    if ($bannerId) {
        if (unlockBannerById($bannerId)) {
            echo "<script>alert('Đã mở khóa banner! Banner sẽ hiển thị trở lại trên trang người dùng.'); window.location.href = '../controller/index.php?pg=cuahang&tabId=tab15';</script>";
        } else {
            echo "<script>alert('Mở khóa banner thất bại! Vui lòng thử lại.'); window.location.href = '../controller/index.php?pg=cuahang&tabId=tab15';</script>";
        }
    } else {
        echo "<script>alert('Không tìm thấy banner!'); window.location.href = '../controller/index.php?pg=cuahang&tabId=tab15';</script>";
    }
?>
