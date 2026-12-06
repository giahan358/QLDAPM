-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th12 03, 2026 lúc 10:35 AM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `webbansach`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `banner`
--

CREATE TABLE `banner` (
  `idbanner` int(11) NOT NULL,
  `hinhanh` varchar(255) NOT NULL,
  `mota` text NOT NULL,
  `trangthai` tinyint(1) NOT NULL DEFAULT 1 COMMENT '1=hien thi, 0=an'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `banner`
--

INSERT INTO `banner` (`idbanner`, `hinhanh`, `mota`, `trangthai`) VALUES
(1, 'img/ANH_BANNER_MOI/banner5.webp', 'Banner quảng cáo sách ngày tết', 1),
(2, 'img/banner/banner2.webp', 'Banner Rộng mở giãn đơn.', 1),
(3, 'img/banner/banner3.webp', 'Banner Câu đố trí não', 1),
(4, 'img/banner/banner4.webp', 'Banner hồi sinh đứa trẻ bên trong bạn.', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `checkout_payment_attempts`
--

CREATE TABLE `checkout_payment_attempts` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `checkout_id` bigint(20) UNSIGNED NOT NULL,
  `attempt_no` tinyint(3) UNSIGNED NOT NULL,
  `txn_ref` varchar(100) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `amount` bigint(20) UNSIGNED NOT NULL,
  `create_date` char(14) NOT NULL,
  `expire_date` char(14) NOT NULL,
  `status` enum('PENDING','PAID','FAILED','REVIEW') NOT NULL DEFAULT 'PENDING',
  `transaction_no` varchar(32) CHARACTER SET ascii COLLATE ascii_bin DEFAULT NULL,
  `response_code` char(2) DEFAULT NULL,
  `transaction_status` char(2) DEFAULT NULL,
  `raw_response` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`raw_response`)),
  `confirmed_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `last_query_at` datetime DEFAULT NULL,
  `last_query_response` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`last_query_response`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `checkout_payment_attempts`
--

INSERT INTO `checkout_payment_attempts` (`id`, `checkout_id`, `attempt_no`, `txn_ref`, `amount`, `create_date`, `expire_date`, `status`, `transaction_no`, `response_code`, `transaction_status`, `raw_response`, `confirmed_at`, `created_at`, `last_query_at`, `last_query_response`) VALUES
(5, 5, 1, 'UB20260913234048b3186a7684ff3204', 175000, '20260913234048', '20260913235548', 'PAID', '15678623', '00', '00', '{\"vnp_ResponseId\":\"347c1e331c5049dbb31d41ee84c98a1f\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB20260913234048b3186a7684ff3204\",\"vnp_Amount\":\"17500000\",\"vnp_OrderInfo\":\"Thanh toan don hang 5\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260913234108\",\"vnp_TransactionNo\":\"15678623\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"34a22d8c95689d80d689c13fc7975e530d658faf9c5e1d320c56088a56ad6a8589241414e303b349f8dad6d3592bc95218eb91c638e36dfa9af1f40eef3d31db\"}', '2026-09-13 23:41:15', '2026-09-13 23:40:48', '2026-09-13 23:41:13', '{\"vnp_ResponseId\":\"347c1e331c5049dbb31d41ee84c98a1f\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB20260913234048b3186a7684ff3204\",\"vnp_Amount\":\"17500000\",\"vnp_OrderInfo\":\"Thanh toan don hang 5\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260913234108\",\"vnp_TransactionNo\":\"15678623\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"34a22d8c95689d80d689c13fc7975e530d658faf9c5e1d320c56088a56ad6a8589241414e303b349f8dad6d3592bc95218eb91c638e36dfa9af1f40eef3d31db\"}'),
(6, 6, 1, 'UB20260913234236ce28f9da00296278', 39311922, '20260913234236', '20260913235736', 'PAID', '15678624', '00', '00', '{\"vnp_ResponseId\":\"bbb8a4a6f04d4fee897eb43875093d06\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB20260913234236ce28f9da00296278\",\"vnp_Amount\":\"3931192200\",\"vnp_OrderInfo\":\"Thanh toan don hang 6\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260913234255\",\"vnp_TransactionNo\":\"15678624\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"9cf3edaaa3ed38cda92542439cb202f3b770766c9d831596d17a66c6022e512e4d3cfcb5b993a2d5a6111e9560b78a1b32c8fadc22488aa833118e36b765c247\"}', '2026-09-13 23:43:05', '2026-09-13 23:42:36', '2026-09-13 23:43:04', '{\"vnp_ResponseId\":\"bbb8a4a6f04d4fee897eb43875093d06\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB20260913234236ce28f9da00296278\",\"vnp_Amount\":\"3931192200\",\"vnp_OrderInfo\":\"Thanh toan don hang 6\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260913234255\",\"vnp_TransactionNo\":\"15678624\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"9cf3edaaa3ed38cda92542439cb202f3b770766c9d831596d17a66c6022e512e4d3cfcb5b993a2d5a6111e9560b78a1b32c8fadc22488aa833118e36b765c247\"}'),
(7, 7, 1, 'UB2026091413001880f1b8428708dfd1', 13103974, '20260914130018', '20260914131518', 'PAID', '15678884', '00', '00', '{\"vnp_ResponseId\":\"c094a1bee6be48ad932875962a58eb05\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB2026091413001880f1b8428708dfd1\",\"vnp_Amount\":\"1310397400\",\"vnp_OrderInfo\":\"Thanh toan don hang 7\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260914130129\",\"vnp_TransactionNo\":\"15678884\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"6256046a4b7cf6ff8467d1b06808c82cd4ff8331b8fa6985e1bd40e1ff6efda5f17d9d040e4e6c280f211a7246bb6177384e28f8b85d9caefd893dbe14fb5863\"}', '2026-09-14 13:01:38', '2026-09-14 13:00:18', '2026-09-14 13:01:37', '{\"vnp_ResponseId\":\"c094a1bee6be48ad932875962a58eb05\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB2026091413001880f1b8428708dfd1\",\"vnp_Amount\":\"1310397400\",\"vnp_OrderInfo\":\"Thanh toan don hang 7\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260914130129\",\"vnp_TransactionNo\":\"15678884\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"6256046a4b7cf6ff8467d1b06808c82cd4ff8331b8fa6985e1bd40e1ff6efda5f17d9d040e4e6c280f211a7246bb6177384e28f8b85d9caefd893dbe14fb5863\"}'),
(8, 8, 1, 'UB20260914133157db8d37c573af53de', 65000, '20260914133157', '20260914134657', 'PAID', '15678908', '00', '00', '{\"vnp_ResponseId\":\"8877c09826be4509926a202f915e01f7\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB20260914133157db8d37c573af53de\",\"vnp_Amount\":\"6500000\",\"vnp_OrderInfo\":\"Thanh toan don hang 8\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260914133226\",\"vnp_TransactionNo\":\"15678908\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"668342603677d1f111792274c6bb8b170088bb2c85081df9ad695536b1c607427eca813995b99d7aae75f90ea7d8487dd6c53e9e2d8f2d10d5f211fcf833800f\"}', '2026-09-14 13:32:34', '2026-09-14 13:31:57', '2026-09-14 13:32:33', '{\"vnp_ResponseId\":\"8877c09826be4509926a202f915e01f7\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB20260914133157db8d37c573af53de\",\"vnp_Amount\":\"6500000\",\"vnp_OrderInfo\":\"Thanh toan don hang 8\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260914133226\",\"vnp_TransactionNo\":\"15678908\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"668342603677d1f111792274c6bb8b170088bb2c85081df9ad695536b1c607427eca813995b99d7aae75f90ea7d8487dd6c53e9e2d8f2d10d5f211fcf833800f\"}'),
(9, 26, 1, 'UB202609142138093c68353104791f4a', 175000, '20260914213809', '20260914215309', 'PAID', '15679345', '00', '00', '{\"vnp_ResponseId\":\"2152787d61c542f2a7fe460cdabc2b26\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB202609142138093c68353104791f4a\",\"vnp_Amount\":\"17500000\",\"vnp_OrderInfo\":\"Thanh toan don hang 26\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260914213851\",\"vnp_TransactionNo\":\"15679345\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"ada1aae1725768d334c0ffa56eae99b23689be69e7231490b2203d59da78b737001a3578fd47a11ad7786c66ef6d1ad7a87b629e06bde47daafa2b84a769be2a\"}', '2026-09-14 21:38:58', '2026-09-14 21:38:09', '2026-09-14 21:38:57', '{\"vnp_ResponseId\":\"2152787d61c542f2a7fe460cdabc2b26\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB202609142138093c68353104791f4a\",\"vnp_Amount\":\"17500000\",\"vnp_OrderInfo\":\"Thanh toan don hang 26\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260914213851\",\"vnp_TransactionNo\":\"15679345\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"ada1aae1725768d334c0ffa56eae99b23689be69e7231490b2203d59da78b737001a3578fd47a11ad7786c66ef6d1ad7a87b629e06bde47daafa2b84a769be2a\"}'),
(10, 27, 1, 'UB202609142145090f3b346e0dd3ac12', 175000, '20260914214509', '20260914220009', 'PAID', '15679352', '00', '00', '{\"vnp_ResponseId\":\"9eb910d8670f4405b90dbbf52bbe0ff1\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB202609142145090f3b346e0dd3ac12\",\"vnp_Amount\":\"17500000\",\"vnp_OrderInfo\":\"Thanh toan don hang 27\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260914214545\",\"vnp_TransactionNo\":\"15679352\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"dc7bc962a5feae9dcfe7e325f18dd37bc8aeb5aeac23d25117d93149ce279b68c4fa3e47f6c14530132a124a1523c9806f9dc5cf4959fe7a6e18bb8e0dfe6fcc\"}', '2026-09-14 21:45:54', '2026-09-14 21:45:09', '2026-09-14 21:45:54', '{\"vnp_ResponseId\":\"9eb910d8670f4405b90dbbf52bbe0ff1\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB202609142145090f3b346e0dd3ac12\",\"vnp_Amount\":\"17500000\",\"vnp_OrderInfo\":\"Thanh toan don hang 27\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260914214545\",\"vnp_TransactionNo\":\"15679352\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"dc7bc962a5feae9dcfe7e325f18dd37bc8aeb5aeac23d25117d93149ce279b68c4fa3e47f6c14530132a124a1523c9806f9dc5cf4959fe7a6e18bb8e0dfe6fcc\"}'),
(11, 28, 1, 'UB2026091421483337fd6337d21237e9', 110000, '20260914214833', '20260914220333', 'PAID', '15679354', '00', '00', '{\"vnp_ResponseId\":\"84371852b82348b788e1d4e01c6429d5\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB2026091421483337fd6337d21237e9\",\"vnp_Amount\":\"11000000\",\"vnp_OrderInfo\":\"Thanh toan don hang 28\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260914214904\",\"vnp_TransactionNo\":\"15679354\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"2db71fad607e0a5d24d11e24b4344d567a9d9a04c96930fa381fd720099e29cc6788cec70007796a6852e7df80215377e9436a11d61f54100d453a6ec4828c85\"}', '2026-09-14 21:49:09', '2026-09-14 21:48:33', '2026-09-14 21:49:09', '{\"vnp_ResponseId\":\"84371852b82348b788e1d4e01c6429d5\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB2026091421483337fd6337d21237e9\",\"vnp_Amount\":\"11000000\",\"vnp_OrderInfo\":\"Thanh toan don hang 28\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260914214904\",\"vnp_TransactionNo\":\"15679354\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"2db71fad607e0a5d24d11e24b4344d567a9d9a04c96930fa381fd720099e29cc6788cec70007796a6852e7df80215377e9436a11d61f54100d453a6ec4828c85\"}'),
(12, 29, 1, 'UB20260914215038461e447a5537cd2d', 110000, '20260914215038', '20260914220538', 'PAID', '15679356', '00', '00', '{\"vnp_ResponseId\":\"dc5739e5a33f41ada6a8fce8b5fc2d4e\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB20260914215038461e447a5537cd2d\",\"vnp_Amount\":\"11000000\",\"vnp_OrderInfo\":\"Thanh toan don hang 29\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260914215230\",\"vnp_TransactionNo\":\"15679356\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"d9c5e28dbfe9cd2ab93b0fd27c8dbd068e81f2b83049498868d07e9b981f9664e5afc0fde3e429c76c296df8497f651acb21c3756ea49a5e78ad9a27d6fe222b\"}', '2026-09-14 22:02:53', '2026-09-14 21:50:38', '2026-09-14 22:02:53', '{\"vnp_ResponseId\":\"dc5739e5a33f41ada6a8fce8b5fc2d4e\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB20260914215038461e447a5537cd2d\",\"vnp_Amount\":\"11000000\",\"vnp_OrderInfo\":\"Thanh toan don hang 29\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260914215230\",\"vnp_TransactionNo\":\"15679356\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"d9c5e28dbfe9cd2ab93b0fd27c8dbd068e81f2b83049498868d07e9b981f9664e5afc0fde3e429c76c296df8497f651acb21c3756ea49a5e78ad9a27d6fe222b\"}'),
(13, 30, 1, 'UB20260914220440f423de4d704a7059', 110000, '20260914220440', '20260914221940', 'PAID', '15679362', '00', '00', '{\"vnp_ResponseId\":\"5fd52cfd423941e1bf13a79644c6f6b9\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB20260914220440f423de4d704a7059\",\"vnp_Amount\":\"11000000\",\"vnp_OrderInfo\":\"Thanh toan don hang 30\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260914220615\",\"vnp_TransactionNo\":\"15679362\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"094560070edd432b914b5d0890e259f5787aa7fc40537b594e6364e63a712627417b3edcf2f49171957e493399fcbb08f2709fd7425a8b4ed44c9af91be5519f\"}', '2026-09-14 22:10:33', '2026-09-14 22:04:40', '2026-09-14 22:10:30', '{\"vnp_ResponseId\":\"5fd52cfd423941e1bf13a79644c6f6b9\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB20260914220440f423de4d704a7059\",\"vnp_Amount\":\"11000000\",\"vnp_OrderInfo\":\"Thanh toan don hang 30\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260914220615\",\"vnp_TransactionNo\":\"15679362\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"094560070edd432b914b5d0890e259f5787aa7fc40537b594e6364e63a712627417b3edcf2f49171957e493399fcbb08f2709fd7425a8b4ed44c9af91be5519f\"}'),
(14, 31, 1, 'UB2026091422124675fdefe88ff4e20f', 175000, '20260914221246', '20260914222746', 'PAID', '15679366', '00', '00', '{\"vnp_ResponseId\":\"9cbcbb54912d41beaec8591a14d5b1df\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB2026091422124675fdefe88ff4e20f\",\"vnp_Amount\":\"17500000\",\"vnp_OrderInfo\":\"Thanh toan don hang 31\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260914221310\",\"vnp_TransactionNo\":\"15679366\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"0f2eaa52cc0c424ad50b9fad0899346bcd36c7b0f7b24cd8bda23d72970aede4cdadd3ff3997b1c5906494b11857cc39f38a717d4860868cac14f1fde7f10719\"}', '2026-09-14 22:13:15', '2026-09-14 22:12:46', '2026-09-14 22:13:15', '{\"vnp_ResponseId\":\"9cbcbb54912d41beaec8591a14d5b1df\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB2026091422124675fdefe88ff4e20f\",\"vnp_Amount\":\"17500000\",\"vnp_OrderInfo\":\"Thanh toan don hang 31\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260914221310\",\"vnp_TransactionNo\":\"15679366\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"0f2eaa52cc0c424ad50b9fad0899346bcd36c7b0f7b24cd8bda23d72970aede4cdadd3ff3997b1c5906494b11857cc39f38a717d4860868cac14f1fde7f10719\"}'),
(15, 33, 1, 'UB20260915210100bfa05c2a1fa16683', 110000, '20260915210100', '20260915211600', 'PAID', '15680212', '00', '00', '{\"vnp_ResponseId\":\"801aff59413f4da494e164b605b97402\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB20260915210100bfa05c2a1fa16683\",\"vnp_Amount\":\"11000000\",\"vnp_OrderInfo\":\"Thanh toan don hang 33\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260915210410\",\"vnp_TransactionNo\":\"15680212\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"694b921c0ba785ee699d0ac917ae5e683fd9f62996e2ccdf8aefd76b36cedc176d08913edab5519a116a3356535673c2189d62a2f586386a47314e34cb22f12c\"}', '2026-09-15 21:06:31', '2026-09-15 21:01:00', '2026-09-15 21:06:31', '{\"vnp_ResponseId\":\"801aff59413f4da494e164b605b97402\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB20260915210100bfa05c2a1fa16683\",\"vnp_Amount\":\"11000000\",\"vnp_OrderInfo\":\"Thanh toan don hang 33\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260915210410\",\"vnp_TransactionNo\":\"15680212\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"694b921c0ba785ee699d0ac917ae5e683fd9f62996e2ccdf8aefd76b36cedc176d08913edab5519a116a3356535673c2189d62a2f586386a47314e34cb22f12c\"}'),
(16, 38, 1, 'UB20260915211142e6fe8526c4773352', 45000, '20260915211142', '20260915212642', 'PAID', '15680218', '00', '00', '{\"vnp_ResponseId\":\"090f3bd305b64fd8a51b4c95ca0c207b\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB20260915211142e6fe8526c4773352\",\"vnp_Amount\":\"4500000\",\"vnp_OrderInfo\":\"Thanh toan don hang 38\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260915211438\",\"vnp_TransactionNo\":\"15680218\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"f743a89f7040f45f0714762a6d33295dab8a31fe966832250b0bdeda353e57d3e6ef18cb25561325dfde3a4669af6323c55e50d580dbb070aca499cfc3323437\"}', '2026-09-15 21:17:01', '2026-09-15 21:11:42', '2026-09-15 21:17:01', '{\"vnp_ResponseId\":\"090f3bd305b64fd8a51b4c95ca0c207b\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB20260915211142e6fe8526c4773352\",\"vnp_Amount\":\"4500000\",\"vnp_OrderInfo\":\"Thanh toan don hang 38\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260915211438\",\"vnp_TransactionNo\":\"15680218\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"f743a89f7040f45f0714762a6d33295dab8a31fe966832250b0bdeda353e57d3e6ef18cb25561325dfde3a4669af6323c55e50d580dbb070aca499cfc3323437\"}'),
(17, 39, 1, 'UB202609152113387bdc8a187daec517', 140000, '20260915211338', '20260915212838', 'PAID', '15680225', '00', '00', '{\"vnp_ResponseId\":\"c095b1190b9d4bf694c59299ec6dfca5\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB202609152113387bdc8a187daec517\",\"vnp_Amount\":\"14000000\",\"vnp_OrderInfo\":\"Thanh toan don hang 39\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260915212536\",\"vnp_TransactionNo\":\"15680225\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"8f01f645cfe537a959e850903466edd197057c5c60668f3152237393a09545eb5fbd6101e18b2d25d4a52d532f4cc17f9ac07ba05c6279470ea38c3b019fd1d8\"}', '2026-09-15 21:28:36', '2026-09-15 21:13:38', '2026-09-15 21:28:35', '{\"vnp_ResponseId\":\"c095b1190b9d4bf694c59299ec6dfca5\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB202609152113387bdc8a187daec517\",\"vnp_Amount\":\"14000000\",\"vnp_OrderInfo\":\"Thanh toan don hang 39\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260915212536\",\"vnp_TransactionNo\":\"15680225\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"8f01f645cfe537a959e850903466edd197057c5c60668f3152237393a09545eb5fbd6101e18b2d25d4a52d532f4cc17f9ac07ba05c6279470ea38c3b019fd1d8\"}'),
(18, 42, 1, 'UB20260915213058723eb10b091003ef', 240000, '20260915213058', '20260915214558', 'PAID', '15680231', '00', '00', '{\"vnp_ResponseId\":\"3199f81959954b139def78c875b74ab3\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB20260915213058723eb10b091003ef\",\"vnp_Amount\":\"24000000\",\"vnp_OrderInfo\":\"Thanh toan don hang 42\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260915213753\",\"vnp_TransactionNo\":\"15680231\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"3419da3b73eb57d2ca71327d63e7badbb64ae59d3c488f29c2de503f593ffde5caa4294ece347508d524203cade8039918376fff6eac14a2c43f6e892dd456d1\"}', '2026-09-15 21:38:02', '2026-09-15 21:30:58', '2026-09-15 21:38:01', '{\"vnp_ResponseId\":\"3199f81959954b139def78c875b74ab3\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB20260915213058723eb10b091003ef\",\"vnp_Amount\":\"24000000\",\"vnp_OrderInfo\":\"Thanh toan don hang 42\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260915213753\",\"vnp_TransactionNo\":\"15680231\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"3419da3b73eb57d2ca71327d63e7badbb64ae59d3c488f29c2de503f593ffde5caa4294ece347508d524203cade8039918376fff6eac14a2c43f6e892dd456d1\"}'),
(19, 43, 1, 'UB202609152330355dc0c1f3f562c985', 110000, '20260915233035', '20260915234535', 'PAID', '15680274', '00', '00', '{\"vnp_ResponseId\":\"591d015384754e93b04f4d488686a2a1\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB202609152330355dc0c1f3f562c985\",\"vnp_Amount\":\"11000000\",\"vnp_OrderInfo\":\"Thanh toan don hang 43\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260915233256\",\"vnp_TransactionNo\":\"15680274\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"9d948b9e629537bf513aa666217912f96a8fcd81b2efd4d45356bcbff2cd5b23f098b7078786a6ace9f9ae48400223014dc0d25bdf448a3701c46df0bd60ff3e\"}', '2026-09-15 23:33:03', '2026-09-15 23:30:35', '2026-09-15 23:33:02', '{\"vnp_ResponseId\":\"591d015384754e93b04f4d488686a2a1\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB202609152330355dc0c1f3f562c985\",\"vnp_Amount\":\"11000000\",\"vnp_OrderInfo\":\"Thanh toan don hang 43\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260915233256\",\"vnp_TransactionNo\":\"15680274\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"9d948b9e629537bf513aa666217912f96a8fcd81b2efd4d45356bcbff2cd5b23f098b7078786a6ace9f9ae48400223014dc0d25bdf448a3701c46df0bd60ff3e\"}'),
(20, 44, 1, 'UB20260915233323941fb01a84abd7f8', 175000, '20260915233323', '20260915234823', 'PAID', '15680275', '00', '00', '{\"vnp_ResponseId\":\"fac68b949be3499391dc6e0d15e6eb6c\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB20260915233323941fb01a84abd7f8\",\"vnp_Amount\":\"17500000\",\"vnp_OrderInfo\":\"Thanh toan don hang 44\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260915233452\",\"vnp_TransactionNo\":\"15680275\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"a895b14f5ecccd583e0c4025afe0bd098ab7bcc14bda1e588ce750af40c014bcdd6fd45dbe23e44c3a633730495d5e327269aab3bfa979e86bc272abf3b24c22\"}', '2026-09-15 23:53:08', '2026-09-15 23:33:23', '2026-09-15 23:53:07', '{\"vnp_ResponseId\":\"fac68b949be3499391dc6e0d15e6eb6c\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB20260915233323941fb01a84abd7f8\",\"vnp_Amount\":\"17500000\",\"vnp_OrderInfo\":\"Thanh toan don hang 44\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260915233452\",\"vnp_TransactionNo\":\"15680275\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"a895b14f5ecccd583e0c4025afe0bd098ab7bcc14bda1e588ce750af40c014bcdd6fd45dbe23e44c3a633730495d5e327269aab3bfa979e86bc272abf3b24c22\"}'),
(21, 45, 1, 'UB202609152354133f29461c4aefac41', 175000, '20260915235413', '20260916000913', 'PENDING', NULL, NULL, NULL, NULL, NULL, '2026-09-15 23:54:13', '2026-09-26 01:16:47', '{\"vnp_ResponseId\":\"af9d52862ff843a0b4799fb6cd5fc56d\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB202609152354133f29461c4aefac41\",\"vnp_Amount\":\"17500000\",\"vnp_OrderInfo\":\"Thanh toan don hang 45\",\"vnp_BankCode\":\"VNPAY\",\"vnp_PayDate\":\"20260915235413\",\"vnp_TransactionNo\":\"5481831\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"11\",\"vnp_SecureHash\":\"64cc58bba9c921b4edc95e9450443d7fc015f8727aed558dcd20d516bc0accc56327c911142f30649c51010c0d73af8fdbe1490e56c97c5a5a935846e1ef6f90\"}'),
(22, 46, 1, 'UB202609160941011de988e592b8d100', 55000, '20260916094101', '20260916095601', 'PAID', '15680460', '00', '00', '{\"vnp_ResponseId\":\"2e7ae6b026be41eabad6bcb433de765b\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB202609160941011de988e592b8d100\",\"vnp_Amount\":\"5500000\",\"vnp_OrderInfo\":\"Thanh toan don hang 46\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260916094218\",\"vnp_TransactionNo\":\"15680460\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"138808d6739b15d097a44c4b082c4fc0aa950af66f14918b9bff23ffb391063e394f871dc9d8b6cdedc836e4b5ecc146f95339688c75e2f88dfd6ce8c1574b8c\"}', '2026-09-16 09:42:24', '2026-09-16 09:41:01', '2026-09-16 09:42:23', '{\"vnp_ResponseId\":\"2e7ae6b026be41eabad6bcb433de765b\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB202609160941011de988e592b8d100\",\"vnp_Amount\":\"5500000\",\"vnp_OrderInfo\":\"Thanh toan don hang 46\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260916094218\",\"vnp_TransactionNo\":\"15680460\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"00\",\"vnp_SecureHash\":\"138808d6739b15d097a44c4b082c4fc0aa950af66f14918b9bff23ffb391063e394f871dc9d8b6cdedc836e4b5ecc146f95339688c75e2f88dfd6ce8c1574b8c\"}'),
(23, 47, 1, 'UB20260916094243d0817b8bb5136fea', 85000, '20260916094243', '20260916095743', 'PENDING', NULL, NULL, NULL, NULL, NULL, '2026-09-16 09:42:43', '2026-09-26 02:42:49', '{\"vnp_ResponseId\":\"b67d683c99d64e3899bcd097ba4d4c4c\",\"vnp_Command\":\"querydr\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"QueryDR success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB20260916094243d0817b8bb5136fea\",\"vnp_Amount\":\"8500000\",\"vnp_OrderInfo\":\"Thanh toan don hang 47\",\"vnp_BankCode\":\"VNPAY\",\"vnp_PayDate\":\"20260916094313\",\"vnp_TransactionNo\":\"5482144\",\"vnp_TransactionType\":\"01\",\"vnp_TransactionStatus\":\"08\",\"vnp_SecureHash\":\"4f992285c7a469f5ef77192d8fdf7abce2960987c607139fdb6f074f6ec1a1ac1fe265c2d852416ae0f4388f07abe208b16891d8f38e36f13213c53b576ac2b3\"}');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `checkout_sessions`
--

CREATE TABLE `checkout_sessions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `customer_id` int(11) NOT NULL,
  `address_id` int(11) NOT NULL,
  `request_key` varchar(64) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `method` varchar(32) NOT NULL,
  `amount` bigint(20) UNSIGNED NOT NULL,
  `items` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`items`)),
  `address_snapshot` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`address_snapshot`)),
  `status` enum('PENDING','PAID','FAILED','REVIEW') NOT NULL DEFAULT 'PENDING',
  `invoice_id` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `checkout_sessions`
--

INSERT INTO `checkout_sessions` (`id`, `customer_id`, `address_id`, `request_key`, `method`, `amount`, `items`, `address_snapshot`, `status`, `invoice_id`, `created_at`) VALUES
(5, 1, 5, '5a9aee80a5f25ec5cc3928f37e2dbfea', 'vnpay', 175000, '[{\"cart_id\":26,\"book_id\":8,\"quantity\":1,\"price\":65000},{\"cart_id\":27,\"book_id\":9,\"quantity\":1,\"price\":110000}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PAID', 28, '2026-09-13 23:40:48'),
(6, 1, 5, '22eada05cacb27f076e8ae0cfa7fa77e', 'vnpay', 39311922, '[{\"cart_id\":28,\"book_id\":1,\"quantity\":3,\"price\":13103974}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PAID', 29, '2026-09-13 23:42:36'),
(7, 1, 5, '131da0426d0e7a4b54418f1616a8bbb7', 'vnpay', 13103974, '[{\"cart_id\":29,\"book_id\":1,\"quantity\":1,\"price\":13103974}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PAID', 30, '2026-09-14 13:00:18'),
(8, 1, 5, '0583c68b258b464191c29260722e4085', 'vnpay', 65000, '[{\"cart_id\":30,\"book_id\":8,\"quantity\":1,\"price\":65000}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PAID', 31, '2026-09-14 13:31:57'),
(9, 1, 5, 'bfe4436eb19aeb4cf162f2c030137efa', 'cod', 13103974, '[{\"cart_id\":31,\"book_id\":1,\"quantity\":1,\"price\":13103974}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PENDING', 32, '2026-09-14 15:58:30'),
(10, 1, 5, 'c5a5a96e87b11288a81c8dcd3203fafc', 'cod', 13103974, '[{\"cart_id\":32,\"book_id\":1,\"quantity\":1,\"price\":13103974}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PENDING', 33, '2026-09-14 16:00:42'),
(11, 1, 5, 'f0391ad5b1efa78122ac746f0e02586a', 'cod', 305000, '[{\"cart_id\":35,\"book_id\":1,\"quantity\":1,\"price\":130000},{\"cart_id\":33,\"book_id\":8,\"quantity\":2,\"price\":65000},{\"cart_id\":34,\"book_id\":10,\"quantity\":1,\"price\":45000}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PENDING', 34, '2026-09-14 16:16:15'),
(12, 1, 5, '24b19ca1b4a7013bd1553d41622b89be', 'cod', 65000, '[{\"cart_id\":36,\"book_id\":8,\"quantity\":1,\"price\":65000}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PENDING', 35, '2026-09-14 16:23:00'),
(13, 1, 5, '450b11a37d40b9890659ff2d96946083', 'cod', 195000, '[{\"cart_id\":37,\"book_id\":8,\"quantity\":3,\"price\":65000}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PENDING', 36, '2026-09-14 16:26:04'),
(14, 1, 5, 'ff3b1e4a1defed16a7b62b292f276cb6', 'cod', 260000, '[{\"cart_id\":38,\"book_id\":8,\"quantity\":4,\"price\":65000}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PENDING', 37, '2026-09-14 16:30:45'),
(15, 1, 5, 'c348b1c8d2a7fc6f4c586abed175a66a', 'cod', 130000, '[{\"cart_id\":39,\"book_id\":8,\"quantity\":2,\"price\":65000}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PENDING', 38, '2026-09-14 16:32:42'),
(16, 1, 5, '047f18c062619ac3e04d174db78aa696', 'cod', 220000, '[{\"cart_id\":40,\"book_id\":8,\"quantity\":1,\"price\":65000},{\"cart_id\":42,\"book_id\":10,\"quantity\":1,\"price\":45000},{\"cart_id\":41,\"book_id\":24,\"quantity\":1,\"price\":110000}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PENDING', 39, '2026-09-14 16:55:26'),
(17, 1, 5, '87cbb1189e3cd90ab16eec1b90c7076b', 'cod', 65000, '[{\"cart_id\":43,\"book_id\":8,\"quantity\":1,\"price\":65000}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PENDING', 40, '2026-09-14 16:59:06'),
(18, 1, 5, 'a630a284b457dca7030633e84f3f4df0', 'cod', 65000, '[{\"cart_id\":44,\"book_id\":8,\"quantity\":1,\"price\":65000}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PENDING', 41, '2026-09-14 17:01:44'),
(19, 1, 5, 'e5a1e0cecd586ea8638b9bea1c308e26', 'cod', 65000, '[{\"cart_id\":45,\"book_id\":8,\"quantity\":1,\"price\":65000}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PENDING', 42, '2026-09-14 17:03:24'),
(20, 1, 5, '06176e23b3a4e2fda219ba796834db29', 'cod', 110000, '[{\"cart_id\":46,\"book_id\":8,\"quantity\":1,\"price\":65000},{\"cart_id\":47,\"book_id\":10,\"quantity\":1,\"price\":45000}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PENDING', 43, '2026-09-14 17:04:16'),
(21, 1, 5, '10d3152f31eefb08ec482baafd29a8de', 'cod', 175000, '[{\"cart_id\":48,\"book_id\":8,\"quantity\":2,\"price\":65000},{\"cart_id\":49,\"book_id\":10,\"quantity\":1,\"price\":45000}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PENDING', 44, '2026-09-14 17:15:10'),
(22, 1, 5, '394cc644e1732fcbc5a587ff14a572a5', 'cod', 45000, '[{\"cart_id\":50,\"book_id\":10,\"quantity\":1,\"price\":45000}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PENDING', 45, '2026-09-14 18:40:15'),
(23, 1, 5, '591510ed9d34a5e5c7657cd0d2abe955', 'cod', 65000, '[{\"cart_id\":51,\"book_id\":8,\"quantity\":1,\"price\":65000}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PENDING', 46, '2026-09-14 18:43:31'),
(24, 1, 5, '8e80a1bb0453396090395c03582305d9', 'cod', 65000, '[{\"cart_id\":52,\"book_id\":8,\"quantity\":1,\"price\":65000}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PENDING', 47, '2026-09-14 18:45:03'),
(25, 1, 5, 'ec2f6a8bce825347fcb477ad504ca894', 'cod', 65000, '[{\"cart_id\":53,\"book_id\":8,\"quantity\":1,\"price\":65000}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PENDING', 48, '2026-09-14 18:46:36'),
(26, 1, 5, '33932ce8b231446490a55d6979e41167', 'vnpay', 175000, '[{\"cart_id\":54,\"book_id\":8,\"quantity\":1,\"price\":65000},{\"cart_id\":55,\"book_id\":24,\"quantity\":1,\"price\":110000}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PAID', 49, '2026-09-14 21:38:09'),
(27, 1, 5, '74df93591834d1df6f9ca266679c2657', 'vnpay', 175000, '[{\"cart_id\":56,\"book_id\":8,\"quantity\":1,\"price\":65000},{\"cart_id\":57,\"book_id\":9,\"quantity\":1,\"price\":110000}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PAID', 50, '2026-09-14 21:45:09'),
(28, 1, 5, 'dafb51b758910218afbde487baac6815', 'vnpay', 110000, '[{\"cart_id\":58,\"book_id\":8,\"quantity\":1,\"price\":65000},{\"cart_id\":59,\"book_id\":10,\"quantity\":1,\"price\":45000}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PAID', 51, '2026-09-14 21:48:33'),
(29, 1, 5, '8dc343c4592c3b0ba2b66d0cb6be0be7', 'vnpay', 110000, '[{\"cart_id\":60,\"book_id\":8,\"quantity\":1,\"price\":65000},{\"cart_id\":61,\"book_id\":10,\"quantity\":1,\"price\":45000}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PAID', 52, '2026-09-14 21:50:38'),
(30, 1, 5, '3f25f0cde333a7d2b9d23d7e6ca0cda3', 'vnpay', 110000, '[{\"cart_id\":62,\"book_id\":8,\"quantity\":1,\"price\":65000},{\"cart_id\":63,\"book_id\":10,\"quantity\":1,\"price\":45000}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PAID', 53, '2026-09-14 22:04:40'),
(31, 1, 5, '859b8045abe54bdab1452a7e4c5d199b', 'vnpay', 175000, '[{\"cart_id\":64,\"book_id\":2,\"quantity\":1,\"price\":120000},{\"cart_id\":65,\"book_id\":4,\"quantity\":1,\"price\":55000}]', '{\"iddiachi\":5,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh Qu\\u1ea3ng Tr\\u1ecb\",\"huyen\":\"\",\"xa\":\"X\\u00e3 Tri\\u1ec7u Phong\",\"diachi_chitiet\":\"sdfsdfsdf\",\"hotenNgNhan\":\"Phan Ho\\u00e0ng V\\u0169\",\"sdtNgNhan\":\"0387299617\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PAID', 54, '2026-09-14 22:12:46'),
(32, 11, 6, '1759003a075126b069e9aae524b2290e', 'cod', 90000, '[{\"cart_id\":71,\"book_id\":10,\"quantity\":2,\"price\":45000}]', '{\"iddiachi\":6,\"idkhachhang\":11,\"thanhpho\":\"Th\\u00e0nh ph\\u1ed1 H\\u1ed3 Ch\\u00ed Minh\",\"huyen\":\"\",\"xa\":\"X\\u00e3 H\\u00f3c M\\u00f4n\",\"diachi_chitiet\":\"a\",\"hotenNgNhan\":\"Nghi\",\"sdtNgNhan\":\"0703217649\",\"emailNgNhan\":\"\",\"trangthai\":0}', 'PENDING', 55, '2026-09-15 21:00:41'),
(33, 13, 7, 'a11ee0399e15f1f9c1ea54fd5a7297d9', 'vnpay', 110000, '[{\"cart_id\":66,\"book_id\":9,\"quantity\":1,\"price\":110000}]', '{\"iddiachi\":7,\"idkhachhang\":13,\"thanhpho\":\"Th\\u00e0nh ph\\u1ed1 H\\u1ed3 Ch\\u00ed Minh\",\"huyen\":\"\",\"xa\":\"Ph\\u01b0\\u1eddng Ph\\u00fa L\\u00e2m\",\"diachi_chitiet\":\"C\\u01b0 x\\u00e1 Ph\\u00fa L\\u00e2m A\",\"hotenNgNhan\":\"Nguy\\u1ec5n L\\u00ea Th\\u1ee7y Ti\\u00ean\",\"sdtNgNhan\":\"0931458025\",\"emailNgNhan\":\"\",\"trangthai\":0}', 'PAID', 60, '2026-09-15 21:01:00'),
(34, 11, 6, '751f6f973e32d937585909b8943b24d0', 'cod', 180000, '[{\"cart_id\":75,\"book_id\":10,\"quantity\":4,\"price\":45000}]', '{\"iddiachi\":6,\"idkhachhang\":11,\"thanhpho\":\"Th\\u00e0nh ph\\u1ed1 H\\u1ed3 Ch\\u00ed Minh\",\"huyen\":\"\",\"xa\":\"X\\u00e3 H\\u00f3c M\\u00f4n\",\"diachi_chitiet\":\"a\",\"hotenNgNhan\":\"Nghi\",\"sdtNgNhan\":\"0703217649\",\"emailNgNhan\":\"\",\"trangthai\":0}', 'PENDING', 56, '2026-09-15 21:01:53'),
(35, 1, 8, '6ba200b2b7ede92b86efae9a862c9c81', 'cod', 190000, '[{\"cart_id\":74,\"book_id\":13,\"quantity\":1,\"price\":80000},{\"cart_id\":73,\"book_id\":24,\"quantity\":1,\"price\":110000}]', '{\"iddiachi\":8,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh H\\u00e0 T\\u0129nh\",\"huyen\":\"\",\"xa\":\"X\\u00e3 \\u0110\\u1ee9c Th\\u1ecbnh\",\"diachi_chitiet\":\"rrrrrr\",\"hotenNgNhan\":\"han\",\"sdtNgNhan\":\"0123456789\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PENDING', 57, '2026-09-15 21:03:04'),
(36, 11, 6, '9a90ccbeab29efee8f09299f7a15830d', 'cod', 290000, '[{\"cart_id\":77,\"book_id\":9,\"quantity\":1,\"price\":110000},{\"cart_id\":76,\"book_id\":10,\"quantity\":4,\"price\":45000}]', '{\"iddiachi\":6,\"idkhachhang\":11,\"thanhpho\":\"Th\\u00e0nh ph\\u1ed1 H\\u1ed3 Ch\\u00ed Minh\",\"huyen\":\"\",\"xa\":\"X\\u00e3 H\\u00f3c M\\u00f4n\",\"diachi_chitiet\":\"a\",\"hotenNgNhan\":\"Nghi\",\"sdtNgNhan\":\"0703217649\",\"emailNgNhan\":\"\",\"trangthai\":0}', 'PENDING', 58, '2026-09-15 21:04:28'),
(37, 1, 8, '793d2de589efef686ef8c1b87bbcf4f9', 'cod', 110000, '[{\"cart_id\":78,\"book_id\":9,\"quantity\":1,\"price\":110000}]', '{\"iddiachi\":8,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh H\\u00e0 T\\u0129nh\",\"huyen\":\"\",\"xa\":\"X\\u00e3 \\u0110\\u1ee9c Th\\u1ecbnh\",\"diachi_chitiet\":\"mua h\\u00e0ng\",\"hotenNgNhan\":\"h\\u00e2n\",\"sdtNgNhan\":\"0123456789\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PENDING', 59, '2026-09-15 21:04:56'),
(38, 11, 6, '11bfce0e057ef03766ab864f0132c2ec', 'vnpay', 45000, '[{\"cart_id\":86,\"book_id\":10,\"quantity\":1,\"price\":45000}]', '{\"iddiachi\":6,\"idkhachhang\":11,\"thanhpho\":\"Th\\u00e0nh ph\\u1ed1 H\\u1ed3 Ch\\u00ed Minh\",\"huyen\":\"\",\"xa\":\"X\\u00e3 H\\u00f3c M\\u00f4n\",\"diachi_chitiet\":\"a\",\"hotenNgNhan\":\"Nghi\",\"sdtNgNhan\":\"0703217649\",\"emailNgNhan\":\"\",\"trangthai\":0}', 'PAID', 61, '2026-09-15 21:11:42'),
(39, 13, 7, '034f04e07b8ccc5aa3801d949362ff01', 'vnpay', 140000, '[{\"cart_id\":84,\"book_id\":4,\"quantity\":1,\"price\":55000},{\"cart_id\":83,\"book_id\":6,\"quantity\":1,\"price\":85000}]', '{\"iddiachi\":7,\"idkhachhang\":13,\"thanhpho\":\"Th\\u00e0nh ph\\u1ed1 H\\u1ed3 Ch\\u00ed Minh\",\"huyen\":\"\",\"xa\":\"Ph\\u01b0\\u1eddng Ph\\u00fa L\\u00e2m\",\"diachi_chitiet\":\"C\\u01b0 x\\u00e1 Ph\\u00fa L\\u00e2m A\",\"hotenNgNhan\":\"Nguy\\u1ec5n L\\u00ea Th\\u1ee7y Ti\\u00ean\",\"sdtNgNhan\":\"0931458025\",\"emailNgNhan\":\"\",\"trangthai\":0}', 'PAID', 63, '2026-09-15 21:13:38'),
(40, 1, 8, 'fddf7c7fc3c55bd3aa5b672e770562c8', 'cod', 440000, '[{\"cart_id\":85,\"book_id\":9,\"quantity\":4,\"price\":110000}]', '{\"iddiachi\":8,\"idkhachhang\":1,\"thanhpho\":\"T\\u1ec9nh H\\u00e0 T\\u0129nh\",\"huyen\":\"\",\"xa\":\"X\\u00e3 \\u0110\\u1ee9c Th\\u1ecbnh\",\"diachi_chitiet\":\"mua h\\u00e0ng\",\"hotenNgNhan\":\"h\\u00e2n\",\"sdtNgNhan\":\"0123456789\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PENDING', 62, '2026-09-15 21:20:17'),
(41, 11, 6, 'ebba0b7c49f61af8bb87005cb530de9a', 'cod', 230000, '[{\"cart_id\":91,\"book_id\":2,\"quantity\":1,\"price\":120000},{\"cart_id\":87,\"book_id\":24,\"quantity\":1,\"price\":110000}]', '{\"iddiachi\":6,\"idkhachhang\":11,\"thanhpho\":\"Th\\u00e0nh ph\\u1ed1 H\\u1ed3 Ch\\u00ed Minh\",\"huyen\":\"\",\"xa\":\"X\\u00e3 H\\u00f3c M\\u00f4n\",\"diachi_chitiet\":\"a\",\"hotenNgNhan\":\"Nghi\",\"sdtNgNhan\":\"0703217649\",\"emailNgNhan\":\"\",\"trangthai\":0}', 'PENDING', 64, '2026-09-15 21:30:48'),
(42, 13, 7, 'f274e92de1993585c4ea747434952131', 'vnpay', 240000, '[{\"cart_id\":88,\"book_id\":1,\"quantity\":1,\"price\":130000},{\"cart_id\":89,\"book_id\":24,\"quantity\":1,\"price\":110000}]', '{\"iddiachi\":7,\"idkhachhang\":13,\"thanhpho\":\"Th\\u00e0nh ph\\u1ed1 H\\u1ed3 Ch\\u00ed Minh\",\"huyen\":\"\",\"xa\":\"Ph\\u01b0\\u1eddng Ph\\u00fa L\\u00e2m\",\"diachi_chitiet\":\"C\\u01b0 x\\u00e1 Ph\\u00fa L\\u00e2m A\",\"hotenNgNhan\":\"Nguy\\u1ec5n L\\u00ea Th\\u1ee7y Ti\\u00ean\",\"sdtNgNhan\":\"0931458025\",\"emailNgNhan\":\"\",\"trangthai\":0}', 'PAID', 65, '2026-09-15 21:30:58'),
(43, 2, 3, 'cff90d6b0a0517d19c76c3b3376e998c', 'vnpay', 110000, '[{\"cart_id\":94,\"book_id\":8,\"quantity\":1,\"price\":65000},{\"cart_id\":95,\"book_id\":10,\"quantity\":1,\"price\":45000}]', '{\"iddiachi\":3,\"idkhachhang\":2,\"thanhpho\":\"H\\u1ed3 Ch\\u00ed Minh\",\"huyen\":\"Qu\\u1eadn 1\",\"xa\":\"Ph\\u01b0\\u1eddng B\\u1ebfn Ngh\\u00e9\",\"diachi_chitiet\":\"sdsdsd\",\"hotenNgNhan\":\"V\\u0169\",\"sdtNgNhan\":\"0342362164\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PAID', 66, '2026-09-15 23:30:35'),
(44, 2, 3, 'b1dbde3f7e886ca9c757af98e42832c9', 'vnpay', 175000, '[{\"cart_id\":96,\"book_id\":8,\"quantity\":1,\"price\":65000},{\"cart_id\":97,\"book_id\":9,\"quantity\":1,\"price\":110000}]', '{\"iddiachi\":3,\"idkhachhang\":2,\"thanhpho\":\"H\\u1ed3 Ch\\u00ed Minh\",\"huyen\":\"Qu\\u1eadn 1\",\"xa\":\"Ph\\u01b0\\u1eddng B\\u1ebfn Ngh\\u00e9\",\"diachi_chitiet\":\"sdsdsd\",\"hotenNgNhan\":\"V\\u0169\",\"sdtNgNhan\":\"0342362164\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PAID', 67, '2026-09-15 23:33:23'),
(45, 2, 3, '8541a02ea99c5f81e20375209c115e63', 'vnpay', 175000, '[{\"cart_id\":98,\"book_id\":8,\"quantity\":2,\"price\":65000},{\"cart_id\":99,\"book_id\":10,\"quantity\":1,\"price\":45000}]', '{\"iddiachi\":3,\"idkhachhang\":2,\"thanhpho\":\"H\\u1ed3 Ch\\u00ed Minh\",\"huyen\":\"Qu\\u1eadn 1\",\"xa\":\"Ph\\u01b0\\u1eddng B\\u1ebfn Ngh\\u00e9\",\"diachi_chitiet\":\"sdsdsd\",\"hotenNgNhan\":\"V\\u0169\",\"sdtNgNhan\":\"0342362164\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PENDING', NULL, '2026-09-15 23:54:13'),
(46, 2, 3, '43fa5f431f9db11e6d5cc6e428817b06', 'vnpay', 55000, '[{\"cart_id\":0,\"book_id\":4,\"quantity\":1,\"price\":55000}]', '{\"iddiachi\":3,\"idkhachhang\":2,\"thanhpho\":\"H\\u1ed3 Ch\\u00ed Minh\",\"huyen\":\"Qu\\u1eadn 1\",\"xa\":\"Ph\\u01b0\\u1eddng B\\u1ebfn Ngh\\u00e9\",\"diachi_chitiet\":\"sdsdsd\",\"hotenNgNhan\":\"V\\u0169\",\"sdtNgNhan\":\"0342362164\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PAID', 68, '2026-09-16 09:41:01'),
(47, 2, 3, 'c8f545d3908ee6a3d400d4c408ec4cfd', 'vnpay', 85000, '[{\"cart_id\":0,\"book_id\":6,\"quantity\":1,\"price\":85000}]', '{\"iddiachi\":3,\"idkhachhang\":2,\"thanhpho\":\"H\\u1ed3 Ch\\u00ed Minh\",\"huyen\":\"Qu\\u1eadn 1\",\"xa\":\"Ph\\u01b0\\u1eddng B\\u1ebfn Ngh\\u00e9\",\"diachi_chitiet\":\"sdsdsd\",\"hotenNgNhan\":\"V\\u0169\",\"sdtNgNhan\":\"0342362164\",\"emailNgNhan\":\"\",\"trangthai\":1}', 'PENDING', NULL, '2026-09-16 09:42:43'),
(48, 11, 6, '39c83252e8fec3185ceaa1bcb8503ae8', 'cod', 220000, '[{\"cart_id\":100,\"book_id\":8,\"quantity\":1,\"price\":65000},{\"cart_id\":101,\"book_id\":10,\"quantity\":1,\"price\":45000},{\"cart_id\":102,\"book_id\":24,\"quantity\":1,\"price\":110000}]', '{\"iddiachi\":6,\"idkhachhang\":11,\"thanhpho\":\"Th\\u00e0nh ph\\u1ed1 H\\u1ed3 Ch\\u00ed Minh\",\"huyen\":\"\",\"xa\":\"X\\u00e3 H\\u00f3c M\\u00f4n\",\"diachi_chitiet\":\"a\",\"hotenNgNhan\":\"Nghi\",\"sdtNgNhan\":\"0703217649\",\"emailNgNhan\":\"\",\"trangthai\":0}', 'PENDING', 69, '2026-10-17 05:59:54');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chitietdanhmuc`
--

CREATE TABLE `chitietdanhmuc` (
  `idchitietdanhmuc` int(11) NOT NULL,
  `iddanhmuc` int(11) NOT NULL,
  `tenchitietdanhmuc` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `chitietdanhmuc`
--

INSERT INTO `chitietdanhmuc` (`idchitietdanhmuc`, `iddanhmuc`, `tenchitietdanhmuc`) VALUES
(1, 1, 'Tiểu thuyết lãng mạn'),
(2, 1, 'Tiểu thuyết lịch sử'),
(3, 1, 'Tiểu thuyết hiện đại'),
(4, 2, 'Khoa học viễn tưởng không gian'),
(5, 2, 'Khoa học viễn tưởng thời gian'),
(6, 2, 'Khoa học viễn tưởng công nghệ'),
(7, 3, 'Trinh thám kinh điển'),
(8, 3, 'Trinh thám hiện đại'),
(9, 3, 'Trinh thám tâm lý'),
(10, 4, 'Lãng mạn tuổi teen'),
(11, 4, 'Lãng mạn gia đình'),
(12, 4, 'Lãng mạn cổ điển'),
(13, 5, 'Kinh dị siêu nhiên'),
(14, 5, 'Kinh dị tâm lý'),
(15, 5, 'Kinh dị sinh tồn'),
(16, 6, 'Tự truyện cá nhân'),
(17, 6, 'Tự truyện nổi tiếng'),
(18, 6, 'Tự truyện truyền cảm hứng'),
(19, 7, 'Khoa học vật lý'),
(20, 7, 'Khoa học thiên văn'),
(21, 7, 'Khoa học sinh học'),
(22, 8, 'Lịch sử Việt Nam'),
(23, 8, 'Lịch sử thế giới'),
(24, 8, 'Lịch sử chiến tranh'),
(25, 9, 'Truyện tranh thiếu nhi'),
(26, 9, 'Sách giáo dục thiếu nhi'),
(27, 9, 'Truyện cổ tích thiếu nhi'),
(28, 10, 'Kỹ năng giao tiếp'),
(29, 10, 'Kỹ năng quản lý thời gian'),
(30, 10, 'Kỹ năng phát triển bản thân');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chitiethoadon`
--

CREATE TABLE `chitiethoadon` (
  `idchitiethoadon` int(11) NOT NULL,
  `idhoadon` int(11) NOT NULL,
  `idsach` int(11) NOT NULL,
  `soluong` int(11) NOT NULL,
  `gia` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `chitiethoadon`
--

INSERT INTO `chitiethoadon` (`idchitiethoadon`, `idhoadon`, `idsach`, `soluong`, `gia`) VALUES
(23, 28, 8, 1, 65000.00),
(24, 28, 9, 1, 110000.00),
(25, 29, 1, 3, 13103974.00),
(26, 30, 1, 1, 13103974.00),
(27, 31, 8, 1, 65000.00),
(28, 32, 1, 1, 13103974.00),
(29, 33, 1, 1, 13103974.00),
(30, 34, 1, 1, 130000.00),
(31, 34, 8, 2, 65000.00),
(32, 34, 10, 1, 45000.00),
(33, 35, 8, 1, 65000.00),
(34, 36, 8, 3, 65000.00),
(35, 37, 8, 4, 65000.00),
(36, 38, 8, 2, 65000.00),
(37, 39, 8, 1, 65000.00),
(38, 39, 10, 1, 45000.00),
(39, 39, 24, 1, 110000.00),
(40, 40, 8, 1, 65000.00),
(41, 41, 8, 1, 65000.00),
(42, 42, 8, 1, 65000.00),
(43, 43, 8, 1, 65000.00),
(44, 43, 10, 1, 45000.00),
(45, 44, 8, 2, 65000.00),
(46, 44, 10, 1, 45000.00),
(47, 45, 10, 1, 45000.00),
(48, 46, 8, 1, 65000.00),
(49, 47, 8, 1, 65000.00),
(50, 48, 8, 1, 65000.00),
(51, 49, 8, 1, 65000.00),
(52, 49, 24, 1, 110000.00),
(53, 50, 8, 1, 65000.00),
(54, 50, 9, 1, 110000.00),
(55, 51, 8, 1, 65000.00),
(56, 51, 10, 1, 45000.00),
(57, 52, 8, 1, 65000.00),
(58, 52, 10, 1, 45000.00),
(59, 53, 8, 1, 65000.00),
(60, 53, 10, 1, 45000.00),
(61, 54, 2, 1, 120000.00),
(62, 54, 4, 1, 55000.00),
(63, 55, 10, 2, 45000.00),
(64, 56, 10, 4, 45000.00),
(65, 57, 13, 1, 80000.00),
(66, 57, 24, 1, 110000.00),
(67, 58, 9, 1, 110000.00),
(68, 58, 10, 4, 45000.00),
(69, 59, 9, 1, 110000.00),
(70, 60, 9, 1, 110000.00),
(71, 61, 10, 1, 45000.00),
(72, 62, 9, 4, 110000.00),
(73, 63, 4, 1, 55000.00),
(74, 63, 6, 1, 85000.00),
(75, 64, 2, 1, 120000.00),
(76, 64, 24, 1, 110000.00),
(77, 65, 1, 1, 130000.00),
(78, 65, 24, 1, 110000.00),
(79, 66, 8, 1, 65000.00),
(80, 66, 10, 1, 45000.00),
(81, 67, 8, 1, 65000.00),
(82, 67, 9, 1, 110000.00),
(83, 68, 4, 1, 55000.00),
(84, 69, 8, 1, 65000.00),
(85, 69, 10, 1, 45000.00),
(86, 69, 24, 1, 110000.00);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chitietphieunhap`
--

CREATE TABLE `chitietphieunhap` (
  `idchitietphieunhap` int(11) NOT NULL,
  `idphieunhap` int(11) NOT NULL,
  `idsach` int(11) NOT NULL,
  `soluong` int(11) NOT NULL,
  `gia` decimal(10,2) NOT NULL,
  `loinhuan` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `chitietphieunhap`
--

INSERT INTO `chitietphieunhap` (`idchitietphieunhap`, `idphieunhap`, `idsach`, `soluong`, `gia`, `loinhuan`) VALUES
(1, 7, 1, 4, 12599975.00, 4);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `danhmuc`
--

CREATE TABLE `danhmuc` (
  `iddanhmuc` int(11) NOT NULL,
  `tendanhmuc` varchar(255) NOT NULL,
  `trangthai` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `danhmuc`
--

INSERT INTO `danhmuc` (`iddanhmuc`, `tendanhmuc`, `trangthai`) VALUES
(1, 'Sách Văn học', 1),
(2, 'Sách Khoa học', 1),
(3, 'Sách Thiếu nhi', 1),
(4, 'Sách Kỹ năng', 1),
(5, 'Sách Lịch sử', 1),
(6, 'Sách Ngoại văn', 1),
(7, 'Sách Kinh tế', 1),
(8, 'Sách Giáo dục', 1),
(9, 'Sách Tâm lý', 1),
(10, 'Sách Truyện tranh', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `giohang`
--

CREATE TABLE `giohang` (
  `idgiohang` int(11) NOT NULL,
  `idkhachhang` int(11) NOT NULL,
  `idsach` int(11) NOT NULL,
  `soluong` int(11) NOT NULL,
  `trangthai` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `giohang`
--

INSERT INTO `giohang` (`idgiohang`, `idkhachhang`, `idsach`, `soluong`, `trangthai`) VALUES
(90, 1, 10, 2, 1),
(92, 1, 24, 1, 1),
(93, 1, 2, 2, 1),
(98, 2, 8, 1, 1),
(99, 2, 10, 1, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hinhanhsach`
--

CREATE TABLE `hinhanhsach` (
  `idhinhanh` int(11) NOT NULL,
  `idsach` int(11) NOT NULL,
  `duongdananh` varchar(255) NOT NULL,
  `mota` text NOT NULL,
  `trangthai` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `hinhanhsach`
--

INSERT INTO `hinhanhsach` (`idhinhanh`, `idsach`, `duongdananh`, `mota`, `trangthai`) VALUES
(1, 1, 'img/cho_toi_xin_mot_ve/1.jpg', 'Mô tả hình ảnh 1', 1),
(2, 1, 'img/cho_toi_xin_mot_ve/2.jpg', 'Mô tả hình ảnh 2', 1),
(3, 1, 'img/cho_toi_xin_mot_ve/3.jpg', 'Mô tả hình ảnh 3', 1),
(4, 1, 'img/cho_toi_xin_mot_ve/4.jpg', 'Mô tả hình ảnh 4', 1),
(5, 1, 'img/cho_toi_xin_mot_ve/5.jpg', 'Mô tả hình ảnh 5', 1),
(6, 2, 'img/rung_na_uy/1.jpg', 'Mô tả hình ảnh 1', 1),
(7, 2, 'img/rung_na_uy/2.jpg', 'Mô tả hình ảnh 2', 1),
(8, 2, 'img/rung_na_uy/3.jpg', 'Mô tả hình ảnh 3', 1),
(9, 2, 'img/rung_na_uy/4.jpg', 'Mô tả hình ảnh 4', 1),
(10, 2, 'img/rung_na_uy/5.jpg', 'Mô tả hình ảnh 5', 1),
(11, 2, 'img/rung_na_uy/6.jpg', 'Mô tả hình ảnh 6', 1),
(12, 2, 'img/rung_na_uy/7.jpg', 'Mô tả hình ảnh 7', 1),
(13, 3, 'img/an_mang_tren_tau/1.jpg', 'Mô tả hình ảnh 1', 1),
(14, 3, 'img/an_mang_tren_tau/2.jpg', 'Mô tả hình ảnh 2', 1),
(15, 3, 'img/an_mang_tren_tau/3.jpg', 'Mô tả hình ảnh 3', 1),
(16, 3, 'img/an_mang_tren_tau/4.jpg', 'Mô tả hình ảnh 4', 1),
(17, 3, 'img/an_mang_tren_tau/5.jpg', 'Mô tả hình ảnh 5', 1),
(18, 3, 'img/an_mang_tren_tau/6.jpg', 'Mô tả hình ảnh 6', 1),
(19, 3, 'img/an_mang_tren_tau/7.jpg', 'Mô tả hình ảnh 7', 1),
(20, 3, 'img/an_mang_tren_tau/8.jpg', 'Mô tả hình ảnh 8', 1),
(21, 4, 'img/chi_pheo/1.jpg', 'Mô tả hình ảnh 1', 1),
(22, 4, 'img/chi_pheo/2.jpg', 'Mô tả hình ảnh 2', 1),
(23, 4, 'img/chi_pheo/3.jpg', 'Mô tả hình ảnh 3', 1),
(24, 4, 'img/chi_pheo/4.jpg', 'Mô tả hình ảnh 4', 1),
(25, 4, 'img/chi_pheo/5.jpg', 'Mô tả hình ảnh 5', 1),
(26, 4, 'img/chi_pheo/6.jpg', 'Mô tả hình ảnh 6', 1),
(27, 5, 'img/the_shinning/1.jpg', 'Mô tả hình ảnh 1', 1),
(28, 5, 'img/the_shinning/2.jpg', 'Mô tả hình ảnh 2', 1),
(29, 5, 'img/the_shinning/3.jpg', 'Mô tả hình ảnh 3', 1),
(30, 5, 'img/the_shinning/4.jpg', 'Mô tả hình ảnh 4', 1),
(31, 5, 'img/the_shinning/5.jpg', 'Mô tả hình ảnh 5', 1),
(32, 5, 'img/the_shinning/6.jpg', 'Mô tả hình ảnh 6', 1),
(33, 5, 'img/the_shinning/7.jpg', 'Mô tả hình ảnh 7', 1),
(34, 6, 'img/so_do/1.jpg', 'Mô tả hình ảnh 1', 1),
(35, 6, 'img/so_do/2.jpg', 'Mô tả hình ảnh 2', 1),
(36, 6, 'img/so_do/3.jpg', 'Mô tả hình ảnh 3', 1),
(37, 6, 'img/so_do/4.jpg', 'Mô tả hình ảnh 4', 1),
(38, 6, 'img/so_do/5.jpg', 'Mô tả hình ảnh 5', 1),
(39, 6, 'img/so_do/6.jpg', 'Mô tả hình ảnh 6', 1),
(40, 7, 'img/comos/1.jpg', 'Mô tả hình ảnh 1', 1),
(41, 7, 'img/comos/2.jpg', 'Mô tả hình ảnh 2', 1),
(42, 7, 'img/comos/3.jpg', 'Mô tả hình ảnh 3', 1),
(43, 7, 'img/comos/4.jpg', 'Mô tả hình ảnh 4', 1),
(44, 7, 'img/comos/5.jpg', 'Mô tả hình ảnh 5', 1),
(45, 7, 'img/comos/6.jpg', 'Mô tả hình ảnh 6', 1),
(46, 8, 'img/de_men_phieu_luu_ky/bia.jpg', 'Mô tả hình ảnh bìa', 1),
(47, 9, 'img/dac_nhan_tam/1.jpg', 'Mô tả hình ảnh 1', 1),
(48, 9, 'img/dac_nhan_tam/2.jpg', 'Mô tả hình ảnh 2', 1),
(49, 9, 'img/dac_nhan_tam/3.jpg', 'Mô tả hình ảnh 3', 1),
(50, 9, 'img/dac_nhan_tam/4.jpg', 'Mô tả hình ảnh 4', 1),
(51, 9, 'img/dac_nhan_tam/5.jpg', 'Mô tả hình ảnh 5', 1),
(52, 9, 'img/dac_nhan_tam/6.jpg', 'Mô tả hình ảnh 6', 1),
(53, 9, 'img/dac_nhan_tam/7.jpg', 'Mô tả hình ảnh 7', 1),
(54, 9, 'img/dac_nhan_tam/8.jpg', 'Mô tả hình ảnh 8', 1),
(55, 9, 'img/dac_nhan_tam/9.jpg', 'Mô tả hình ảnh 9', 1),
(56, 10, 'img/goc_san_va_khoang_troi/1.jpg', 'Mô tả hình ảnh 1', 1),
(57, 10, 'img/goc_san_va_khoang_troi/2.jpg', 'Mô tả hình ảnh 2', 1),
(58, 10, 'img/goc_san_va_khoang_troi/3.jpg', 'Mô tả hình ảnh 3', 1),
(59, 10, 'img/goc_san_va_khoang_troi/4.jpg', 'Mô tả hình ảnh 4', 1),
(60, 10, 'img/goc_san_va_khoang_troi/5.jpg', 'Mô tả hình ảnh 5', 1),
(61, 10, 'img/goc_san_va_khoang_troi/6.jpg', 'Mô tả hình ảnh 6', 1),
(62, 10, 'img/goc_san_va_khoang_troi/7.jpg', 'Mô tả hình ảnh 7', 1),
(63, 11, 'img/luoc_su_thoi_gian/1.jpg', 'Mô tả hình ảnh 1', 1),
(64, 11, 'img/luoc_su_thoi_gian/2.jpg', 'Mô tả hình ảnh 2', 1),
(65, 11, 'img/luoc_su_thoi_gian/3.jpg', 'Mô tả hình ảnh 3', 1),
(66, 11, 'img/luoc_su_thoi_gian/4.jpg', 'Mô tả hình ảnh 4', 1),
(67, 11, 'img/luoc_su_thoi_gian/5.jpg', 'Mô tả hình ảnh 5', 1),
(68, 11, 'img/luoc_su_thoi_gian/6.jpg', 'Mô tả hình ảnh 6', 1),
(69, 12, 'img/nha_gia_kim/1.jpg', 'Mô tả hình ảnh 1', 1),
(70, 12, 'img/nha_gia_kim/2.jpg', 'Mô tả hình ảnh 2', 1),
(71, 12, 'img/nha_gia_kim/3.jpg', 'Mô tả hình ảnh 3', 1),
(72, 12, 'img/nha_gia_kim/4.jpg', 'Mô tả hình ảnh 4', 1),
(73, 12, 'img/nha_gia_kim/5.jpg', 'Mô tả hình ảnh 5', 1),
(74, 12, 'img/nha_gia_kim/6.jpg', 'Mô tả hình ảnh 6', 1),
(75, 12, 'img/nha_gia_kim/7.jpg', 'Mô tả hình ảnh 7', 1),
(76, 12, 'img/nha_gia_kim/8.jpg', 'Mô tả hình ảnh 8', 1),
(77, 13, 'img/di_tim_le_song/1.jpg', 'Mô tả hình ảnh 1', 1),
(78, 13, 'img/di_tim_le_song/2.jpg', 'Mô tả hình ảnh 2', 1),
(79, 13, 'img/di_tim_le_song/3.jpg', 'Mô tả hình ảnh 3', 1),
(80, 13, 'img/di_tim_le_song/4.jpg', 'Mô tả hình ảnh 4', 1),
(81, 13, 'img/di_tim_le_song/5.jpg', 'Mô tả hình ảnh 5', 1),
(82, 13, 'img/di_tim_le_song/6.jpg', 'Mô tả hình ảnh 6', 1),
(83, 13, 'img/di_tim_le_song/7.jpg', 'Mô tả hình ảnh 7', 1),
(84, 13, 'img/di_tim_le_song/8.jpg', 'Mô tả hình ảnh 8', 1),
(85, 13, 'img/di_tim_le_song/9.jpg', 'Mô tả hình ảnh 9', 1),
(86, 13, 'img/di_tim_le_song/10.jpg', 'Mô tả hình ảnh 10', 1),
(87, 13, 'img/di_tim_le_song/11.jpg', 'Mô tả hình ảnh 11', 1),
(88, 14, 'img/bo_gia/1.jpg', 'Mô tả hình ảnh 1', 1),
(89, 14, 'img/bo_gia/2.jpg', 'Mô tả hình ảnh 2', 1),
(90, 14, 'img/bo_gia/3.jpg', 'Mô tả hình ảnh 3', 1),
(91, 14, 'img/bo_gia/4.jpg', 'Mô tả hình ảnh 4', 1),
(92, 14, 'img/bo_gia/5.jpg', 'Mô tả hình ảnh 5', 1),
(93, 14, 'img/bo_gia/6.jpg', 'Mô tả hình ảnh 6', 1),
(94, 14, 'img/bo_gia/7.jpg', 'Mô tả hình ảnh 7', 1),
(95, 14, 'img/bo_gia/8.jpg', 'Mô tả hình ảnh 8', 1),
(96, 14, 'img/bo_gia/9.jpg', 'Mô tả hình ảnh 9', 1),
(97, 14, 'img/bo_gia/10.jpg', 'Mô tả hình ảnh 10', 1),
(98, 15, 'img/co_gai_den_tu_hom_qua/1.jpg', 'Mô tả hình ảnh 1', 1),
(99, 15, 'img/co_gai_den_tu_hom_qua/2.jpg', 'Mô tả hình ảnh 2', 1),
(100, 15, 'img/co_gai_den_tu_hom_qua/3.jpg', 'Mô tả hình ảnh 3', 1),
(101, 15, 'img/co_gai_den_tu_hom_qua/4.jpg', 'Mô tả hình ảnh 4', 1),
(102, 16, 'img/mat_biet/1.jpg', 'Mô tả hình ảnh 1', 1),
(103, 16, 'img/mat_biet/2.jpg', 'Mô tả hình ảnh 2', 1),
(104, 16, 'img/mat_biet/3.jpg', 'Mô tả hình ảnh 3', 1),
(105, 16, 'img/mat_biet/4.jpg', 'Mô tả hình ảnh 4', 1),
(106, 16, 'img/mat_biet/5.jpg', 'Mô tả hình ảnh 5', 1),
(107, 17, 'img/kafka_ben_bo_bien/1.jpg', 'Mô tả hình ảnh 1', 1),
(108, 17, 'img/kafka_ben_bo_bien/2.jpg', 'Mô tả hình ảnh 2', 1),
(109, 17, 'img/kafka_ben_bo_bien/3.jpg', 'Mô tả hình ảnh 3', 1),
(110, 17, 'img/kafka_ben_bo_bien/4.jpg', 'Mô tả hình ảnh 4', 1),
(111, 17, 'img/kafka_ben_bo_bien/5.jpg', 'Mô tả hình ảnh 5', 1),
(112, 18, 'img/1q84/1.jpg', 'Mô tả hình ảnh 1', 1),
(113, 18, 'img/1q84/2.jpg', 'Mô tả hình ảnh 2', 1),
(114, 18, 'img/1q84/3.jpg', 'Mô tả hình ảnh 3', 1),
(115, 18, 'img/1q84/4.jpg', 'Mô tả hình ảnh 4', 1),
(116, 18, 'img/1q84/5.jpg', 'Mô tả hình ảnh 5', 1),
(117, 18, 'img/1q84/6.jpg', 'Mô tả hình ảnh 6', 1),
(118, 18, 'img/1q84/7.jpg', 'Mô tả hình ảnh 7', 1),
(119, 18, 'img/1q84/8.jpg', 'Mô tả hình ảnh 8', 1),
(120, 18, 'img/1q84/9.jpg', 'Mô tả hình ảnh 9', 1),
(121, 18, 'img/1q84/10.jpg', 'Mô tả hình ảnh 10', 1),
(122, 19, 'img/nhung_nguoi_khon_kho/1.jpg', 'Mô tả hình ảnh 1', 1),
(123, 19, 'img/nhung_nguoi_khon_kho/2.jpg', 'Mô tả hình ảnh 2', 1),
(124, 19, 'img/nhung_nguoi_khon_kho/3.jpg', 'Mô tả hình ảnh 3', 1),
(125, 19, 'img/nhung_nguoi_khon_kho/4.jpg', 'Mô tả hình ảnh 4', 1),
(126, 19, 'img/nhung_nguoi_khon_kho/5.jpg', 'Mô tả hình ảnh 5', 1),
(127, 19, 'img/nhung_nguoi_khon_kho/6.jpg', 'Mô tả hình ảnh 6', 1),
(128, 19, 'img/nhung_nguoi_khon_kho/7.jpg', 'Mô tả hình ảnh 7', 1),
(129, 19, 'img/nhung_nguoi_khon_kho/8.jpg', 'Mô tả hình ảnh 8', 1),
(130, 19, 'img/nhung_nguoi_khon_kho/9.jpg', 'Mô tả hình ảnh 9', 1),
(131, 20, 'img/chien_tranh_va_hoa_binh/1.jpg', 'Mô tả hình ảnh 1', 1),
(132, 20, 'img/chien_tranh_va_hoa_binh/2.jpg', 'Mô tả hình ảnh 2', 1),
(133, 20, 'img/chien_tranh_va_hoa_binh/3.jpg', 'Mô tả hình ảnh 3', 1),
(134, 20, 'img/chien_tranh_va_hoa_binh/4.jpg', 'Mô tả hình ảnh 4', 1),
(135, 21, 'img/tieng_chim_hot_trong_bui_man_gai/1.jpg', 'Mô tả hình ảnh 1', 1),
(136, 21, 'img/tieng_chim_hot_trong_bui_man_gai/2.jpg', 'Mô tả hình ảnh 2', 1),
(137, 21, 'img/tieng_chim_hot_trong_bui_man_gai/3.jpg', 'Mô tả hình ảnh 3', 1),
(138, 21, 'img/tieng_chim_hot_trong_bui_man_gai/4.jpg', 'Mô tả hình ảnh 4', 1),
(139, 21, 'img/tieng_chim_hot_trong_bui_man_gai/5.jpg', 'Mô tả hình ảnh 5', 1),
(140, 21, 'img/tieng_chim_hot_trong_bui_man_gai/6.jpg', 'Mô tả hình ảnh 6', 1),
(141, 21, 'img/tieng_chim_hot_trong_bui_man_gai/7.jpg', 'Mô tả hình ảnh 7', 1),
(142, 22, 'img/ong_gia_va_bien_ca/1.jpg', 'Mô tả hình ảnh 1', 1),
(143, 22, 'img/ong_gia_va_bien_ca/2.jpg', 'Mô tả hình ảnh 2', 1),
(144, 22, 'img/ong_gia_va_bien_ca/3.jpg', 'Mô tả hình ảnh 3', 1),
(145, 22, 'img/ong_gia_va_bien_ca/4.jpg', 'Mô tả hình ảnh 4', 1),
(146, 22, 'img/ong_gia_va_bien_ca/5.jpg', 'Mô tả hình ảnh 5', 1),
(147, 23, 'img/cuon_theo_chieu_gio/1.jpg', 'Mô tả hình ảnh 1', 1),
(148, 23, 'img/cuon_theo_chieu_gio/2.jpg', 'Mô tả hình ảnh 2', 1),
(149, 23, 'img/cuon_theo_chieu_gio/3.jpg', 'Mô tả hình ảnh 3', 1),
(150, 23, 'img/cuon_theo_chieu_gio/4.jpg', 'Mô tả hình ảnh 4', 1),
(151, 24, 'img/harrypotter_va_hon_da_phu_thuy/1.jpg', 'Mô tả hình ảnh 1', 1),
(152, 24, 'img/harrypotter_va_hon_da_phu_thuy/2.jpg', 'Mô tả hình ảnh 2', 1),
(153, 24, 'img/harrypotter_va_hon_da_phu_thuy/3.jpg', 'Mô tả hình ảnh 3', 1),
(154, 24, 'img/harrypotter_va_hon_da_phu_thuy/4.jpg', 'Mô tả hình ảnh 4', 1),
(155, 24, 'img/harrypotter_va_hon_da_phu_thuy/5.jpg', 'Mô tả hình ảnh 5', 1),
(156, 24, 'img/harrypotter_va_hon_da_phu_thuy/6.jpg', 'Mô tả hình ảnh 6', 1),
(157, 24, 'img/harrypotter_va_hon_da_phu_thuy/7.jpg', 'Mô tả hình ảnh 7', 1),
(158, 24, 'img/harrypotter_va_hon_da_phu_thuy/8.jpg', 'Mô tả hình ảnh 8', 1),
(159, 24, 'img/harrypotter_va_hon_da_phu_thuy/9.jpg', 'Mô tả hình ảnh 9', 1),
(160, 25, 'img/harrypoter_va_phong_chua_bi_mat/1.jpg', 'Mô tả hình ảnh 1', 1),
(161, 25, 'img/harrypoter_va_phong_chua_bi_mat/2.jpg', 'Mô tả hình ảnh 2', 1),
(162, 25, 'img/harrypoter_va_phong_chua_bi_mat/3.jpg', 'Mô tả hình ảnh 3', 1),
(163, 26, 'img/harrypotter_va_dia_nguc_buoi/1.jpg', 'Mô tả hình ảnh 1', 1),
(164, 26, 'img/harrypotter_va_dia_nguc_buoi/2.jpg', 'Mô tả hình ảnh 2', 1),
(165, 26, 'img/harrypotter_va_dia_nguc_buoi/3.jpg', 'Mô tả hình ảnh 3', 1),
(166, 26, 'img/harrypotter_va_dia_nguc_buoi/4.jpg', 'Mô tả hình ảnh 4', 1),
(167, 27, 'img/harrypotter_va_cbiec_coc_lua/1.jpg', 'Mô tả hình ảnh 1', 1),
(168, 27, 'img/harrypotter_va_cbiec_coc_lua/2.jpg', 'Mô tả hình ảnh 2', 1),
(169, 27, 'img/harrypotter_va_cbiec_coc_lua/3.jpg', 'Mô tả hình ảnh 3', 1),
(170, 28, 'img/hrpt_va_hoi_phuong_hoang/1.jpg', 'Mô tả hình ảnh 1', 1),
(171, 29, 'img/hrpt_va_hoang_tu_lai/1.jpg', 'Mô tả hình ảnh 1', 1),
(172, 29, 'img/hrpt_va_hoang_tu_lai/2.jpg', 'Mô tả hình ảnh 2', 1),
(173, 29, 'img/hrpt_va_hoang_tu_lai/3.jpg', 'Mô tả hình ảnh 3', 1),
(174, 29, 'img/hrpt_va_hoang_tu_lai/4.jpg', 'Mô tả hình ảnh 4', 1),
(175, 30, 'img/hrpt_va_bao_boi_tu_than/1.jpg', 'Mô tả hình ảnh 1', 1),
(176, 31, 'img/chang_vang/bia.jpg', 'Mô tả hình ảnh bìa', 1),
(177, 32, 'img/trang_non/1.jpg', 'Mô tả hình ảnh 1', 1),
(178, 32, 'img/trang_non/2.jpg', 'Mô tả hình ảnh 2', 1),
(179, 32, 'img/trang_non/3.jpg', 'Mô tả hình ảnh 3', 1),
(180, 32, 'img/trang_non/4.jpg', 'Mô tả hình ảnh 4', 1),
(181, 32, 'img/trang_non/5.jpg', 'Mô tả hình ảnh 5', 1),
(182, 33, 'img/nhat_thuc/1.jpg', 'Mô tả hình ảnh 1', 1),
(183, 33, 'img/nhat_thuc/2.jpg', 'Mô tả hình ảnh 2', 1),
(184, 33, 'img/nhat_thuc/3.jpg', 'Mô tả hình ảnh 3', 1),
(185, 33, 'img/nhat_thuc/4.jpg', 'Mô tả hình ảnh 4', 1),
(186, 33, 'img/nhat_thuc/5.jpg', 'Mô tả hình ảnh 5', 1),
(187, 34, 'img/hung_dong/1.jpg', 'Mô tả hình ảnh 1', 1),
(188, 34, 'img/hung_dong/2.jpg', 'Mô tả hình ảnh 2', 1),
(189, 35, 'img/doi_gio_hu/1.jpg', 'Mô tả hình ảnh 1', 1),
(190, 35, 'img/doi_gio_hu/2.jpg', 'Mô tả hình ảnh 2', 1),
(191, 35, 'img/doi_gio_hu/3.jpg', 'Mô tả hình ảnh 3', 1),
(192, 35, 'img/doi_gio_hu/4.jpg', 'Mô tả hình ảnh 4', 1),
(193, 35, 'img/doi_gio_hu/5.jpg', 'Mô tả hình ảnh 5', 1),
(194, 36, 'img/jane_eyre/1.jpg', 'Mô tả hình ảnh 1', 1),
(195, 36, 'img/jane_eyre/2.jpg', 'Mô tả hình ảnh 2', 1),
(196, 36, 'img/jane_eyre/3.jpg', 'Mô tả hình ảnh 3', 1),
(197, 37, 'img/bat_tre_dong_xanh/1.jpg', 'Mô tả hình ảnh 1', 1),
(198, 37, 'img/bat_tre_dong_xanh/2.jpg', 'Mô tả hình ảnh 2', 1),
(199, 37, 'img/bat_tre_dong_xanh/3.jpg', 'Mô tả hình ảnh 3', 1),
(200, 37, 'img/bat_tre_dong_xanh/4.jpg', 'Mô tả hình ảnh 4', 1),
(201, 37, 'img/bat_tre_dong_xanh/5.jpg', 'Mô tả hình ảnh 5', 1),
(202, 37, 'img/bat_tre_dong_xanh/6.jpg', 'Mô tả hình ảnh 6', 1),
(203, 37, 'img/bat_tre_dong_xanh/7.jpg', 'Mô tả hình ảnh 7', 1),
(204, 37, 'img/bat_tre_dong_xanh/8.jpg', 'Mô tả hình ảnh 8', 1),
(205, 37, 'img/bat_tre_dong_xanh/9.jpg', 'Mô tả hình ảnh 9', 1),
(206, 38, 'img/thep_da_toi_the_day/bia.jpg', 'Mô tả hình ảnh bìa', 1),
(207, 39, 'img/nhung_ke_si_tinh/1.jpg', 'Mô tả hình ảnh 1', 1),
(208, 39, 'img/nhung_ke_si_tinh/2.jpg', 'Mô tả hình ảnh 2', 1),
(209, 39, 'img/nhung_ke_si_tinh/3.jpg', 'Mô tả hình ảnh 3', 1),
(210, 39, 'img/nhung_ke_si_tinh/4.jpg', 'Mô tả hình ảnh 4', 1),
(211, 39, 'img/nhung_ke_si_tinh/5.jpg', 'Mô tả hình ảnh 5', 1),
(212, 39, 'img/nhung_ke_si_tinh/6.jpg', 'Mô tả hình ảnh 6', 1),
(213, 39, 'img/nhung_ke_si_tinh/7.jpg', 'Mô tả hình ảnh 7', 1),
(214, 40, 'img/thang_gu_nha_tho_duc_ba/1.jpg', 'Mô tả hình ảnh 1', 1),
(215, 40, 'img/thang_gu_nha_tho_duc_ba/2.jpg', 'Mô tả hình ảnh 2', 1),
(216, 40, 'img/thang_gu_nha_tho_duc_ba/3.jpg', 'Mô tả hình ảnh 3', 1),
(217, 40, 'img/thang_gu_nha_tho_duc_ba/4.jpg', 'Mô tả hình ảnh 4', 1),
(218, 40, 'img/thang_gu_nha_tho_duc_ba/5.jpg', 'Mô tả hình ảnh 5', 1),
(219, 40, 'img/thang_gu_nha_tho_duc_ba/6.jpg', 'Mô tả hình ảnh 6', 1),
(220, 41, 'img/anna/1.jpg', 'Mô tả hình ảnh 1', 1),
(221, 41, 'img/anna/2.jpg', 'Mô tả hình ảnh 2', 1),
(222, 41, 'img/anna/3.jpg', 'Mô tả hình ảnh 3', 1),
(223, 41, 'img/anna/4.jpg', 'Mô tả hình ảnh 4', 1),
(224, 41, 'img/anna/5.jpg', 'Mô tả hình ảnh 5', 1),
(225, 41, 'img/anna/6.jpg', 'Mô tả hình ảnh 6', 1),
(226, 41, 'img/anna/7.jpg', 'Mô tả hình ảnh 7', 1),
(227, 41, 'img/anna/8.jpg', 'Mô tả hình ảnh 8', 1),
(228, 41, 'img/anna/9.jpg', 'Mô tả hình ảnh 9', 1),
(229, 42, 'img/lolita/1.jpg', 'Mô tả hình ảnh 1', 1),
(230, 42, 'img/lolita/2.jpg', 'Mô tả hình ảnh 2', 1),
(231, 42, 'img/lolita/3.jpg', 'Mô tả hình ảnh 3', 1),
(232, 42, 'img/lolita/4.jpg', 'Mô tả hình ảnh 4', 1),
(233, 42, 'img/lolita/5.jpg', 'Mô tả hình ảnh 5', 1),
(234, 43, 'img/1984/bia.jpg', 'Mô tả hình ảnh bìa', 1),
(235, 44, 'img/trai_suc_vat/bia.jpg', 'Mô tả hình ảnh bìa', 1),
(236, 45, 'img/451/1.jpg', 'Mô tả hình ảnh 1', 1),
(237, 45, 'img/451/2.jpg', 'Mô tả hình ảnh 2', 1),
(238, 45, 'img/451/3.jpg', 'Mô tả hình ảnh 3', 1),
(239, 45, 'img/451/4.jpg', 'Mô tả hình ảnh 4', 1),
(240, 45, 'img/451/5.jpg', 'Mô tả hình ảnh 5', 1),
(241, 45, 'img/451/6.jpg', 'Mô tả hình ảnh 6', 1),
(242, 45, 'img/451/7.jpg', 'Mô tả hình ảnh 7', 1),
(243, 46, 'img/chua_te_cua_nhung_chiec_nha/1.jpg', 'Mô tả hình ảnh 1', 1),
(244, 46, 'img/chua_te_cua_nhung_chiec_nha/2.jpg', 'Mô tả hình ảnh 2', 1),
(245, 46, 'img/chua_te_cua_nhung_chiec_nha/3.jpg', 'Mô tả hình ảnh 3', 1),
(246, 46, 'img/chua_te_cua_nhung_chiec_nha/4.jpg', 'Mô tả hình ảnh 4', 1),
(247, 46, 'img/chua_te_cua_nhung_chiec_nha/5.jpg', 'Mô tả hình ảnh 5', 1),
(248, 46, 'img/chua_te_cua_nhung_chiec_nha/6.jpg', 'Mô tả hình ảnh 6', 1),
(249, 46, 'img/chua_te_cua_nhung_chiec_nha/7.jpg', 'Mô tả hình ảnh 7', 1),
(250, 46, 'img/chua_te_cua_nhung_chiec_nha/8.jpg', 'Mô tả hình ảnh 8', 1),
(251, 47, 'img/hobbit/1.jpg', 'Mô tả hình ảnh 1', 1),
(252, 47, 'img/hobbit/2.jpg', 'Mô tả hình ảnh 2', 1),
(253, 47, 'img/hobbit/3.jpg', 'Mô tả hình ảnh 3', 1),
(254, 47, 'img/hobbit/4.jpg', 'Mô tả hình ảnh 4', 1),
(255, 48, 'img/nguoi_dua_dieu/1.jpg', 'Mô tả hình ảnh 1', 1),
(256, 48, 'img/nguoi_dua_dieu/2.jpg', 'Mô tả hình ảnh 2', 1),
(257, 49, 'img/ngan_mat_troi_ruc_ro/1.jpg', 'Mô tả hình ảnh 1', 1),
(258, 49, 'img/ngan_mat_troi_ruc_ro/2.jpg', 'Mô tả hình ảnh 2', 1),
(259, 50, 'img/va_roi_nui_vong/1.jpg', 'Mô tả hình ảnh 1', 1),
(260, 50, 'img/va_roi_nui_vong/2.jpg', 'Mô tả hình ảnh 2', 1),
(261, 50, 'img/va_roi_nui_vong/3.jpg', 'Mô tả hình ảnh 3', 1),
(262, 51, 'img/dieu_ky_dieu/1.jpg', 'Mô tả hình ảnh 1', 1),
(263, 51, 'img/dieu_ky_dieu/2.jpg', 'Mô tả hình ảnh 2', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hoadon`
--

CREATE TABLE `hoadon` (
  `idhoadon` int(11) NOT NULL,
  `idkhachhang` int(11) NOT NULL,
  `iddiachi` int(11) NOT NULL,
  `idnhanvien` int(11) NOT NULL,
  `phuongthuctt` varchar(255) NOT NULL,
  `ngayxuat` date NOT NULL,
  `tongtien` decimal(10,2) NOT NULL,
  `trangthai` int(11) NOT NULL DEFAULT 1,
  `trangthai_thanhtoan` enum('PENDING','PAID','FAILED','REFUNDED','REVIEW') NOT NULL DEFAULT 'PENDING',
  `stock_deducted` tinyint(1) NOT NULL DEFAULT 0,
  `received_at` datetime DEFAULT NULL,
  `cancel_status` enum('NONE','REQUESTED','APPROVED','REJECTED') NOT NULL DEFAULT 'NONE'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `hoadon`
--

INSERT INTO `hoadon` (`idhoadon`, `idkhachhang`, `iddiachi`, `idnhanvien`, `phuongthuctt`, `ngayxuat`, `tongtien`, `trangthai`, `trangthai_thanhtoan`, `stock_deducted`, `received_at`, `cancel_status`) VALUES
(28, 1, 5, 1, 'VNPAY', '2026-09-13', 175000.00, 2, 'PAID', 1, '2026-09-13 23:44:46', 'NONE'),
(29, 1, 5, 1, 'VNPAY', '2026-09-13', 39311922.00, 2, 'PAID', 1, '2026-09-14 12:59:26', 'NONE'),
(30, 1, 5, 1, 'VNPAY', '2026-09-14', 13103974.00, 2, 'PAID', 1, '2026-09-14 13:03:25', 'NONE'),
(31, 1, 5, 1, 'VNPAY', '2026-09-14', 65000.00, 3, 'PAID', 0, NULL, 'APPROVED'),
(32, 1, 5, 1, 'Thanh toán khi nhận hàng', '2026-09-14', 13103974.00, 3, 'PENDING', 0, NULL, 'APPROVED'),
(33, 1, 5, 1, 'Thanh toán khi nhận hàng', '2026-09-14', 13103974.00, 3, 'PENDING', 0, NULL, 'APPROVED'),
(34, 1, 5, 1, 'Thanh toán khi nhận hàng', '2026-09-14', 305000.00, 2, 'PAID', 1, '2026-09-14 16:18:02', 'NONE'),
(35, 1, 5, 1, 'Thanh toán khi nhận hàng', '2026-09-14', 65000.00, 3, 'PENDING', 0, NULL, 'APPROVED'),
(36, 1, 5, 1, 'Thanh toán khi nhận hàng', '2026-09-14', 195000.00, 3, 'PENDING', 0, NULL, 'APPROVED'),
(37, 1, 5, 1, 'Thanh toán khi nhận hàng', '2026-09-14', 260000.00, 3, 'PENDING', 0, NULL, 'APPROVED'),
(38, 1, 5, 1, 'Thanh toán khi nhận hàng', '2026-09-14', 130000.00, 2, 'PAID', 1, '2026-09-14 16:33:39', 'NONE'),
(39, 1, 5, 1, 'Thanh toán khi nhận hàng', '2026-09-14', 220000.00, 2, 'PAID', 1, '2026-09-14 16:57:35', 'NONE'),
(40, 1, 5, 1, 'Thanh toán khi nhận hàng', '2026-09-14', 65000.00, 3, 'PENDING', 0, NULL, 'APPROVED'),
(41, 1, 5, 1, 'Thanh toán khi nhận hàng', '2026-09-14', 65000.00, 2, 'PAID', 1, '2026-09-14 17:02:53', 'REJECTED'),
(42, 1, 5, 1, 'Thanh toán khi nhận hàng', '2026-09-14', 65000.00, 2, 'PAID', 1, '2026-09-14 17:03:48', 'NONE'),
(43, 1, 5, 1, 'Thanh toán khi nhận hàng', '2026-09-14', 110000.00, 3, 'PENDING', 0, NULL, 'APPROVED'),
(44, 1, 5, 1, 'Thanh toán khi nhận hàng', '2026-09-14', 175000.00, 2, 'PAID', 1, '2026-09-14 17:16:15', 'NONE'),
(45, 1, 5, 1, 'Thanh toán khi nhận hàng', '2026-09-14', 45000.00, 2, 'PAID', 1, '2026-09-14 18:42:15', 'NONE'),
(46, 1, 5, 1, 'Thanh toán khi nhận hàng', '2026-09-14', 65000.00, 3, 'PENDING', 0, NULL, 'APPROVED'),
(47, 1, 5, 1, 'Thanh toán khi nhận hàng', '2026-09-14', 65000.00, 3, 'PENDING', 0, NULL, 'APPROVED'),
(48, 1, 5, 1, 'Thanh toán khi nhận hàng', '2026-09-14', 65000.00, 2, 'PAID', 1, '2026-09-14 18:47:09', 'NONE'),
(49, 1, 5, 1, 'VNPAY', '2026-09-14', 175000.00, 2, 'PAID', 1, '2026-09-14 21:39:42', 'NONE'),
(50, 1, 5, 1, 'VNPAY', '2026-09-14', 175000.00, 3, 'PAID', 0, NULL, 'APPROVED'),
(51, 1, 5, 1, 'VNPAY', '2026-09-14', 110000.00, 3, 'PAID', 0, NULL, 'APPROVED'),
(52, 1, 5, 1, 'VNPAY', '2026-09-14', 110000.00, 2, 'PAID', 1, '2026-09-14 22:11:43', 'REJECTED'),
(53, 1, 5, 1, 'VNPAY', '2026-09-14', 110000.00, 2, 'PAID', 1, '2026-09-14 22:12:23', 'NONE'),
(54, 1, 5, 1, 'VNPAY', '2026-09-14', 175000.00, 3, 'PAID', 0, NULL, 'APPROVED'),
(55, 11, 6, 1, 'Thanh toán khi nhận hàng', '2026-09-15', 90000.00, 3, 'PENDING', 0, NULL, 'APPROVED'),
(56, 11, 6, 1, 'Thanh toán khi nhận hàng', '2026-09-15', 180000.00, 2, 'PAID', 1, '2026-09-15 21:11:47', 'REJECTED'),
(57, 1, 8, 1, 'Thanh toán khi nhận hàng', '2026-09-15', 190000.00, 0, 'PENDING', 1, NULL, 'NONE'),
(58, 11, 6, 1, 'Thanh toán khi nhận hàng', '2026-09-15', 290000.00, 3, 'PENDING', 0, NULL, 'APPROVED'),
(59, 1, 8, 1, 'Thanh toán khi nhận hàng', '2026-09-15', 110000.00, 2, 'PAID', 1, '2026-09-15 21:14:44', 'NONE'),
(60, 13, 7, 1, 'VNPAY', '2026-09-15', 110000.00, 2, 'PAID', 1, '2026-09-15 21:11:41', 'NONE'),
(61, 11, 6, 1, 'VNPAY', '2026-09-15', 45000.00, 3, 'PAID', 0, NULL, 'APPROVED'),
(62, 1, 8, 1, 'Thanh toán khi nhận hàng', '2026-09-15', 440000.00, 0, 'PENDING', 1, NULL, 'NONE'),
(63, 13, 7, 1, 'VNPAY', '2026-09-15', 140000.00, 0, 'PAID', 1, NULL, 'NONE'),
(64, 11, 6, 1, 'Thanh toán khi nhận hàng', '2026-09-15', 230000.00, 2, 'PAID', 1, '2026-09-15 21:31:51', 'NONE'),
(65, 13, 7, 1, 'VNPAY', '2026-09-15', 240000.00, 0, 'PAID', 1, NULL, 'NONE'),
(66, 2, 3, 1, 'VNPAY', '2026-09-15', 110000.00, 0, 'PAID', 1, NULL, 'NONE'),
(67, 2, 3, 1, 'VNPAY', '2026-09-15', 175000.00, 0, 'PAID', 1, NULL, 'NONE'),
(68, 2, 3, 1, 'VNPAY', '2026-09-16', 55000.00, 0, 'PAID', 1, NULL, 'NONE'),
(69, 11, 6, 1, 'Thanh toán khi nhận hàng', '2026-10-17', 220000.00, 0, 'PENDING', 1, NULL, 'NONE');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `khachhang`
--

CREATE TABLE `khachhang` (
  `idkhachhang` int(11) NOT NULL,
  `ten` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `sodienthoai` varchar(20) NOT NULL,
  `trangthai` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `khachhang`
--

INSERT INTO `khachhang` (`idkhachhang`, `ten`, `email`, `sodienthoai`, `trangthai`) VALUES
(1, 'Nguyễn Văn B', 'nguyenvana@gmail.com', '0912345678', 0),
(2, 'Trần Thị B', 'tranthib@gmail.com', '0987654321', 0),
(3, 'Lê Văn C', 'levanc@yahoo.com', '0909123456', 1),
(4, 'Phạm Thị D', 'phamthid@gmail.com', '0978123456', 1),
(5, 'Hoàng Văn E', 'hoangve@outlook.com', '0967890123', 1),
(6, 'Vũ Thị F', 'vuthif@gmail.com', '0912456789', 0),
(7, 'Đặng Văn G', 'dangvang@yahoo.com', '0988123456', 0),
(8, 'Bùi Thị H', 'buithih@gmail.com', '0909876543', 1),
(9, 'Mai Văn I', 'maivani@gmail.com', '0977123456', 1),
(10, 'Lý Thị K', 'lythik@outlook.com', '0966789012', 1),
(11, 'ss', 'ss@gmail.com', '0123456789', 1),
(12, 'Phạm Thị D', 'phamthid@example.com', '0898788788', 1),
(13, 'Nguyễn lê thủy tiên', 'thuytiennguyenle22@gmail.com', '0931458025', 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nhacungcap`
--

CREATE TABLE `nhacungcap` (
  `idnhacungcap` int(11) NOT NULL,
  `tenncc` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `sodienthoai` varchar(20) NOT NULL,
  `diachi` varchar(255) NOT NULL,
  `trangthai` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nhacungcap`
--

INSERT INTO `nhacungcap` (`idnhacungcap`, `tenncc`, `email`, `sodienthoai`, `diachi`, `trangthai`) VALUES
(1, 'Công ty TNHH Fahasa', 'fahasa@gmail.com', '0909123456', '60 Lê Lợi, Q1, TP.HCM', 1),
(2, 'Công ty Sách Phương Nam', 'phuongnam@gmail.com', '0918234567', '940 Đường 3/2, Q10, TP.HCM', 1),
(3, 'Công ty Tiki', 'tiki@gmail.com', '0987654321', '52 Lê Đại Hành, Hà Nội', 1),
(4, 'Công ty Vinabook', 'vinabook@gmail.com', '0932145678', '300A Nguyễn Tất Thành, Q4, TP.HCM', 1),
(5, 'Công ty Alpha Books', 'alphabooks@gmail.com', '0945123789', '176 Thái Hà, Hà Nội', 1),
(6, 'Công ty Nhã Nam', 'nhanam@gmail.com', '0912345678', '59 Đỗ Quang, Hà Nội', 1),
(7, 'Công ty Sách Đông A', 'donga@gmail.com', '0903456789', '33 Đặng Dung, Hà Nội', 1),
(8, 'Công ty First News', 'firstnews@gmail.com', '0934567890', '11H Nguyễn Thị Minh Khai, TP.HCM', 1),
(9, 'Công ty Sách Thái Hà', 'thaiha@gmail.com', '0915678901', '119C Lý Chính Thắng, TP.HCM', 1),
(10, 'Công ty Sách Minh Lâm', 'minhlam@gmail.com', '0906789012', '45 Nguyễn Huệ, Huế', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nhanvien`
--

CREATE TABLE `nhanvien` (
  `idnhanvien` int(11) NOT NULL,
  `ten` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `chucvu` varchar(255) NOT NULL,
  `sodienthoai` varchar(20) NOT NULL,
  `trangthai` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nhanvien`
--

INSERT INTO `nhanvien` (`idnhanvien`, `ten`, `email`, `chucvu`, `sodienthoai`, `trangthai`) VALUES
(1, 'Nguyễn Văn A', 'nguyenvana@example.com', 'Nhân viên bán hàng', '0999888777', 1),
(2, 'Trần Thị B', 'tranthib@example.com', 'Nhân viên nhập hàng', '0123456789', 0),
(3, 'Lê Văn C', 'levancc@example.com', 'Quản lý', '0898787765', 0),
(4, 'Phạm Thị D', 'phamthid@example.com', 'Quản trị viên', '0898788788', 1),
(5, 'd', 'ss@gmail.com', 'Default', '0387299617', 1),
(6, 'd', 'phanvu260823@gmail.com', 'Nhân viên bán hàng', '0342362164', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nhaxuatban`
--

CREATE TABLE `nhaxuatban` (
  `idnhaxuatban` int(11) NOT NULL,
  `tennxb` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `sodienthoai` varchar(20) NOT NULL,
  `diachi` varchar(255) NOT NULL,
  `trangthai` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `nhaxuatban`
--

INSERT INTO `nhaxuatban` (`idnhaxuatban`, `tennxb`, `email`, `sodienthoai`, `diachi`, `trangthai`) VALUES
(1, 'NXB Trẻ', 'nxbtre@gmail.com', '0909123456', '161 Lý Chính Thắng, Q3, TP.HCM', 0),
(2, 'NXB Kim Đồng', 'kimdong@nxb.com', '0918234567', '55 Quang Trung, Hà Nội', 1),
(3, 'NXB Văn Học', 'vanhoc@nxb.com', '0987654321', '18 Nguyễn Du, Hà Nội', 1),
(4, 'NXB Tổng Hợp', 'tonghop@nxb.com', '0932145678', '62 Nguyễn Thị Minh Khai,\r\n\r\n TP.HCM', 1),
(5, 'NXB Giáo Dục', 'giaoduc@nxb.com', '0945123789', '81 Trần Quốc Toàn, Hà Nội', 1),
(6, 'NXB Khoa Học', 'khoahoc@nxb.com', '0912345678', '24 Tràng Thi, Hà Nội', 1),
(7, 'NXB Phụ Nữ', 'phunu@nxb.com', '0903456789', '47 Hàng Chuối, Hà Nội', 1),
(8, 'NXB Hội Nhà Văn', 'hoinhavan@nxb.com', '0934567890', '9 Nguyễn Đình Chiểu, TP.HCM', 1),
(9, 'NXB Thế Giới', 'thegioi@nxb.com', '0915678901', '46 Trần Hưng Đạo, Hà Nội', 1),
(10, 'NXB Thanh Niên', 'thanhnien@nxb.com', '0906789012', '64 Bà Triệu, TP.HCM', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `order_cancel_requests`
--

CREATE TABLE `order_cancel_requests` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `status` enum('PENDING','APPROVED','REJECTED') NOT NULL,
  `reason` varchar(500) NOT NULL,
  `decision_note` varchar(500) DEFAULT NULL,
  `staff_id` int(11) DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `decided_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `order_cancel_requests`
--

INSERT INTO `order_cancel_requests` (`id`, `order_id`, `customer_id`, `status`, `reason`, `decision_note`, `staff_id`, `created_at`, `decided_at`) VALUES
(1, 31, 1, 'APPROVED', 'sdfg', NULL, NULL, '2026-09-14 13:33:01', '2026-09-14 13:33:01'),
(2, 32, 1, 'APPROVED', 'dở', NULL, NULL, '2026-09-14 15:59:53', '2026-09-14 15:59:53'),
(3, 33, 1, 'APPROVED', 'sdfsdfsdf', 'ddf', 1, '2026-09-14 16:01:46', '2026-09-14 16:04:38'),
(4, 35, 1, 'APPROVED', 'không thích', NULL, NULL, '2026-09-14 16:23:33', '2026-09-14 16:23:33'),
(5, 36, 1, 'APPROVED', 'không thích', '', 1, '2026-09-14 16:26:57', '2026-09-14 16:27:27'),
(6, 37, 1, 'APPROVED', 'hủy', '', 1, '2026-09-14 16:31:33', '2026-09-14 16:31:44'),
(7, 40, 1, 'APPROVED', 'hahha', NULL, NULL, '2026-09-14 16:59:18', '2026-09-14 16:59:18'),
(8, 41, 1, 'REJECTED', 'rgsfsdaf', 'ádfsadfsadf', 1, '2026-09-14 17:02:15', '2026-09-14 17:02:32'),
(9, 43, 1, 'APPROVED', 'csdsdsd', 'sdsdsđs', 1, '2026-09-14 17:04:36', '2026-09-14 17:04:48'),
(10, 46, 1, 'APPROVED', 'tôi không thích', NULL, NULL, '2026-09-14 18:43:44', '2026-09-14 18:43:44'),
(11, 47, 1, 'APPROVED', 'tôi không thích', 'oke', 1, '2026-09-14 18:45:42', '2026-09-14 18:45:59'),
(12, 50, 1, 'APPROVED', 'không thích', 'oke', 1, '2026-09-14 21:46:35', '2026-09-14 21:46:54'),
(13, 51, 1, 'APPROVED', 'không thích', NULL, NULL, '2026-09-14 21:49:17', '2026-09-14 21:49:17'),
(14, 52, 1, 'REJECTED', 'không thích', 'deo nhe', 1, '2026-09-14 22:11:19', '2026-09-14 22:11:34'),
(15, 54, 1, 'APPROVED', 'không thích', 'd', 1, '2026-09-14 22:13:39', '2026-09-14 22:14:30'),
(16, 58, 11, 'APPROVED', 'aaa', NULL, NULL, '2026-09-15 21:07:18', '2026-09-15 21:07:18'),
(17, 56, 11, 'REJECTED', 'a', 'không', 1, '2026-09-15 21:08:23', '2026-09-15 21:08:35'),
(18, 55, 11, 'APPROVED', 'a', 'oke', 1, '2026-09-15 21:09:19', '2026-09-15 21:09:28'),
(19, 61, 11, 'APPROVED', 'A', NULL, NULL, '2026-09-15 21:17:16', '2026-09-15 21:17:16');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `order_refunds`
--

CREATE TABLE `order_refunds` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` int(11) NOT NULL,
  `payment_id` bigint(20) UNSIGNED NOT NULL,
  `amount` bigint(20) UNSIGNED NOT NULL,
  `request_id` varchar(32) CHARACTER SET ascii COLLATE ascii_bin NOT NULL,
  `status` enum('QUEUED','SENDING','PROCESSING','SUCCEEDED','REJECTED','UNKNOWN','REVIEW') NOT NULL DEFAULT 'QUEUED',
  `response_code` varchar(2) DEFAULT NULL,
  `transaction_status` varchar(2) DEFAULT NULL,
  `raw_request` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`raw_request`)),
  `raw_response` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`raw_response`)),
  `last_query_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL,
  `updated_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `order_refunds`
--

INSERT INTO `order_refunds` (`id`, `order_id`, `payment_id`, `amount`, `request_id`, `status`, `response_code`, `transaction_status`, `raw_request`, `raw_response`, `last_query_at`, `created_at`, `updated_at`) VALUES
(1, 31, 8, 65000, 'af1076407f1c7946b63222ead71e21f1', 'PROCESSING', '00', '05', '{\"vnp_RequestId\":\"af1076407f1c7946b63222ead71e21f1\",\"vnp_Version\":\"2.1.0\",\"vnp_Command\":\"refund\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TransactionType\":\"02\",\"vnp_TxnRef\":\"UB20260914133157db8d37c573af53de\",\"vnp_Amount\":\"6500000\",\"vnp_TransactionNo\":\"15678908\",\"vnp_TransactionDate\":\"20260914133157\",\"vnp_CreateBy\":\"Customer1\",\"vnp_CreateDate\":\"20260914133301\",\"vnp_IpAddr\":\"127.0.0.1\",\"vnp_OrderInfo\":\"Hoan tien af1076407f1c7946b63222ead71e21f1\",\"vnp_SecureHash\":\"30ed22fece244d4304fd46157f889187ad9a8f4a2363020595f1cf45dff913b8593656e7a5d51642a02ac1b3f0e5cbd05a71830df5170b4c2ba8478a1b9581b6\"}', '{\"vnp_ResponseId\":\"8a1a0b94a94b4abfb27c94e8d6f8747f\",\"vnp_Command\":\"refund\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"Refund success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB20260914133157db8d37c573af53de\",\"vnp_Amount\":\"6500000\",\"vnp_OrderInfo\":\"Hoan tien af1076407f1c7946b63222ead71e21f1\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260914133301\",\"vnp_TransactionNo\":\"15678910\",\"vnp_TransactionType\":\"02\",\"vnp_TransactionStatus\":\"05\",\"vnp_SecureHash\":\"e784be720968a563ac2ac1c14e255857675b84e01a84887037b0d25947f28ab23455134e320db861105305bab6bdb21babc380b44ef0910932343156b68e894b\"}', '2026-09-14 16:33:06', '2026-09-14 13:33:01', '2026-09-14 13:33:03'),
(2, 50, 10, 175000, 'cab00ca7eaa40756d5e5454393a7fc42', 'PROCESSING', '00', '05', '{\"vnp_RequestId\":\"cab00ca7eaa40756d5e5454393a7fc42\",\"vnp_Version\":\"2.1.0\",\"vnp_Command\":\"refund\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TransactionType\":\"02\",\"vnp_TxnRef\":\"UB202609142145090f3b346e0dd3ac12\",\"vnp_Amount\":\"17500000\",\"vnp_TransactionNo\":\"15679352\",\"vnp_TransactionDate\":\"20260914214509\",\"vnp_CreateBy\":\"Admin1\",\"vnp_CreateDate\":\"20260914214654\",\"vnp_IpAddr\":\"127.0.0.1\",\"vnp_OrderInfo\":\"Hoan tien cab00ca7eaa40756d5e5454393a7fc42\",\"vnp_SecureHash\":\"e4812bf43a8b609861c37e2aaaba55da8ee65542ca19576431aa34140ea03760f1539506a929c5ffb944ec714057fd103c1dab11439cdb381ff65f8403e06648\"}', '{\"vnp_ResponseId\":\"4f3126305e2e4ad4944138757d5e5102\",\"vnp_Command\":\"refund\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"Refund success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB202609142145090f3b346e0dd3ac12\",\"vnp_Amount\":\"17500000\",\"vnp_OrderInfo\":\"Hoan tien cab00ca7eaa40756d5e5454393a7fc42\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260914214654\",\"vnp_TransactionNo\":\"15679353\",\"vnp_TransactionType\":\"02\",\"vnp_TransactionStatus\":\"05\",\"vnp_SecureHash\":\"4c92bf84bbea863a58793e352241063b854eced81536f414a54da95fa21be0674734cae8df55a7261838eadae466645f974dcf1431d2f9b32fce03d8f015ab34\"}', '2026-09-14 22:14:50', '2026-09-14 21:46:53', '2026-09-14 21:46:56'),
(3, 51, 11, 110000, '1a5a937986230e58ee254276ab7a715d', 'PROCESSING', '00', '05', '{\"vnp_RequestId\":\"1a5a937986230e58ee254276ab7a715d\",\"vnp_Version\":\"2.1.0\",\"vnp_Command\":\"refund\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TransactionType\":\"02\",\"vnp_TxnRef\":\"UB2026091421483337fd6337d21237e9\",\"vnp_Amount\":\"11000000\",\"vnp_TransactionNo\":\"15679354\",\"vnp_TransactionDate\":\"20260914214833\",\"vnp_CreateBy\":\"Customer1\",\"vnp_CreateDate\":\"20260914214917\",\"vnp_IpAddr\":\"127.0.0.1\",\"vnp_OrderInfo\":\"Hoan tien 1a5a937986230e58ee254276ab7a715d\",\"vnp_SecureHash\":\"6f83a371f650f941b09487f2e9c0682c5f839c0ec0f8d6c8fcecd08b89e4635b09c1298ea065dd0fdd884fd00bc5db7b531fdb31464faeddbfdaf71b2a8eb8ae\"}', '{\"vnp_ResponseId\":\"45cec225bc7548289fef01b0d63ebd4a\",\"vnp_Command\":\"refund\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"Refund success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB2026091421483337fd6337d21237e9\",\"vnp_Amount\":\"11000000\",\"vnp_OrderInfo\":\"Hoan tien 1a5a937986230e58ee254276ab7a715d\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260914214917\",\"vnp_TransactionNo\":\"15679355\",\"vnp_TransactionType\":\"02\",\"vnp_TransactionStatus\":\"05\",\"vnp_SecureHash\":\"74cf7284badaa07ed15f02e411ac9836fa90e2c0060d1bdfed6d36e643e7d4911711c195c0b1e0a6e948846089d69ebeca388a99f4edde31c10caeea0afc5809\"}', '2026-09-14 22:14:52', '2026-09-14 21:49:17', '2026-09-14 21:49:19'),
(4, 54, 14, 175000, '37a49507d4590741f10f90a3b87cf813', 'PROCESSING', '00', '05', '{\"vnp_RequestId\":\"37a49507d4590741f10f90a3b87cf813\",\"vnp_Version\":\"2.1.0\",\"vnp_Command\":\"refund\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TransactionType\":\"02\",\"vnp_TxnRef\":\"UB2026091422124675fdefe88ff4e20f\",\"vnp_Amount\":\"17500000\",\"vnp_TransactionNo\":\"15679366\",\"vnp_TransactionDate\":\"20260914221246\",\"vnp_CreateBy\":\"Admin1\",\"vnp_CreateDate\":\"20260914221430\",\"vnp_IpAddr\":\"127.0.0.1\",\"vnp_OrderInfo\":\"Hoan tien 37a49507d4590741f10f90a3b87cf813\",\"vnp_SecureHash\":\"a291223b69d14792d7bc0e4b0e5c50954ada3c9391f93deb394ed1e391f8473cc6b4be6d5dbe08a02ba165b9fa939684bf7e036b669d847980761d65ae353447\"}', '{\"vnp_ResponseId\":\"e1453fd7f71a4dc78faaa2cbd08b8634\",\"vnp_Command\":\"refund\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"Refund success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB2026091422124675fdefe88ff4e20f\",\"vnp_Amount\":\"17500000\",\"vnp_OrderInfo\":\"Hoan tien 37a49507d4590741f10f90a3b87cf813\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260914221430\",\"vnp_TransactionNo\":\"15679367\",\"vnp_TransactionType\":\"02\",\"vnp_TransactionStatus\":\"05\",\"vnp_SecureHash\":\"cb0726ae480dd42cf2d24098e05a4ffb074cb1910841b39f00134cb8dc5e3dff7667276c0e126483de7d602b226df10f33a4e33234853d555b8579f57f26bbb2\"}', '2026-09-15 20:55:32', '2026-09-14 22:14:29', '2026-09-14 22:14:32'),
(5, 61, 16, 45000, '01c63249033e06abc2ed6afd17f5c611', 'PROCESSING', '00', '05', '{\"vnp_RequestId\":\"01c63249033e06abc2ed6afd17f5c611\",\"vnp_Version\":\"2.1.0\",\"vnp_Command\":\"refund\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TransactionType\":\"02\",\"vnp_TxnRef\":\"UB20260915211142e6fe8526c4773352\",\"vnp_Amount\":\"4500000\",\"vnp_TransactionNo\":\"15680218\",\"vnp_TransactionDate\":\"20260915211142\",\"vnp_CreateBy\":\"Customer11\",\"vnp_CreateDate\":\"20260915211716\",\"vnp_IpAddr\":\"127.0.0.1\",\"vnp_OrderInfo\":\"Hoan tien 01c63249033e06abc2ed6afd17f5c611\",\"vnp_SecureHash\":\"060cf15500604f227dc67eb6828e2bd4e614e90a62f4cd09f17d2231b11e266d7b373c4d22af99a7d331c176380573da62f21122ec888ea25f933f18398a2987\"}', '{\"vnp_ResponseId\":\"622b4986f2ab418fbbdaf04c1d7f091a\",\"vnp_Command\":\"refund\",\"vnp_ResponseCode\":\"00\",\"vnp_Message\":\"Refund success\",\"vnp_TmnCode\":\"3U4JVDQP\",\"vnp_TxnRef\":\"UB20260915211142e6fe8526c4773352\",\"vnp_Amount\":\"4500000\",\"vnp_OrderInfo\":\"Hoan tien 01c63249033e06abc2ed6afd17f5c611\",\"vnp_BankCode\":\"NCB\",\"vnp_PayDate\":\"20260915211717\",\"vnp_TransactionNo\":\"15680222\",\"vnp_TransactionType\":\"02\",\"vnp_TransactionStatus\":\"05\",\"vnp_SecureHash\":\"9124846c850685f1f6ec7e710b13625a88e576ba5ad52c9892f39dab280e467d6a383a55f85c1916ca65f1bb81d26d65a2527ac5fe28c61390bbd93db305431b\"}', NULL, '2026-09-15 21:17:16', '2026-09-15 21:17:17');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phanquyen`
--

CREATE TABLE `phanquyen` (
  `Quyen` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Default' COMMENT 'Tên quyền',
  `QLSanPham` int(1) NOT NULL DEFAULT 0,
  `QLDanhMuc` int(1) NOT NULL DEFAULT 0,
  `QLNhanVien` int(1) NOT NULL DEFAULT 0,
  `QLKhachHang` int(1) NOT NULL DEFAULT 0,
  `QLNhaCungCap` int(1) NOT NULL DEFAULT 0,
  `QLDonHang` int(1) NOT NULL DEFAULT 0,
  `QLPhieuNhap` int(1) NOT NULL DEFAULT 0,
  `QLThongke` int(1) NOT NULL DEFAULT 0,
  `QLTaiKhoan` int(1) NOT NULL DEFAULT 0,
  `QLPhanQuyen` int(1) NOT NULL DEFAULT 0,
  `QLCuaHang` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `phanquyen`
--

INSERT INTO `phanquyen` (`Quyen`, `QLSanPham`, `QLDanhMuc`, `QLNhanVien`, `QLKhachHang`, `QLNhaCungCap`, `QLDonHang`, `QLPhieuNhap`, `QLThongke`, `QLTaiKhoan`, `QLPhanQuyen`, `QLCuaHang`) VALUES
('Default', 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1),
('Nhân viên bán hàng', 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0),
('Nhân viên nhập hàng', 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1),
('Quản lý', 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1),
('Quản trị viên', 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phieunhap`
--

CREATE TABLE `phieunhap` (
  `idphieunhap` int(11) NOT NULL,
  `idnhacungcap` int(11) NOT NULL,
  `idnhanvien` int(11) NOT NULL,
  `ngaynhap` date NOT NULL,
  `tongtien` decimal(10,2) NOT NULL,
  `trangthai` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `phieunhap`
--

INSERT INTO `phieunhap` (`idphieunhap`, `idnhacungcap`, `idnhanvien`, `ngaynhap`, `tongtien`, `trangthai`) VALUES
(1, 1, 1, '2025-12-01', 99999999.99, 0),
(2, 1, 1, '2025-12-01', 99999999.99, 0),
(3, 1, 1, '2025-12-01', 99999999.99, 0),
(4, 1, 1, '2025-12-01', 185175.00, 1),
(5, 3, 1, '2025-12-01', 2052780.00, 1),
(6, 1, 1, '2025-12-01', 225000.00, 1),
(7, 2, 1, '2025-12-01', 503999.00, 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product_reviews`
--

CREATE TABLE `product_reviews` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `order_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `book_id` int(11) NOT NULL,
  `rating` tinyint(3) UNSIGNED NOT NULL,
  `comment` varchar(2000) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `product_reviews`
--

INSERT INTO `product_reviews` (`id`, `order_id`, `customer_id`, `book_id`, `rating`, `comment`, `created_at`) VALUES
(1, 30, 1, 1, 4, 'ssdfasdfsadf', '2026-09-14 13:25:09'),
(2, 28, 1, 8, 4, 'fcxcxcc', '2026-09-14 13:27:42'),
(3, 29, 1, 1, 5, 'tuyệt vời', '2026-09-14 17:16:36'),
(4, 44, 1, 8, 5, 'hay', '2026-09-14 17:17:36'),
(5, 44, 1, 10, 5, 'ngonn', '2026-09-14 17:17:50'),
(6, 48, 1, 8, 5, 'sdsdsdsd', '2026-09-14 18:47:49'),
(7, 60, 13, 9, 5, 'Tuyệt vời', '2026-09-15 21:12:07'),
(8, 59, 1, 9, 5, 'sách hay', '2026-09-15 21:16:55'),
(9, 56, 11, 10, 5, 'abc', '2026-09-15 21:21:35'),
(10, 64, 11, 2, 5, 'tốt', '2026-09-15 21:36:23'),
(11, 64, 11, 24, 4, 'good', '2026-09-15 21:40:22');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `product_review_images`
--

CREATE TABLE `product_review_images` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `review_id` bigint(20) UNSIGNED NOT NULL,
  `filename` varchar(80) CHARACTER SET ascii COLLATE ascii_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `product_review_images`
--

INSERT INTO `product_review_images` (`id`, `review_id`, `filename`) VALUES
(1, 1, '3e410b53abd235d419af97602525c5a8126c4e23.png'),
(2, 3, '65c536073682e3ea68a5c22d34bab828ad38acbe.png'),
(3, 4, '72ae3927b26cf6cee456553714e15c1694e642d2.png'),
(4, 5, '019e4abe4de71a7a19113e649697fb4cdb9ff0ac.png'),
(5, 6, '0bb60af8e40a743951ada533547b73bfe63e2914.png'),
(6, 10, 'dd720e416831874cb243f1c0a253a6f6d134fc8f.png');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `sach`
--

CREATE TABLE `sach` (
  `idsach` int(11) NOT NULL,
  `tensach` varchar(255) NOT NULL,
  `idtacgia` int(11) NOT NULL,
  `idnhaxuatban` int(11) NOT NULL,
  `idtheloai` int(11) DEFAULT NULL,
  `idctdanhmuc` int(11) NOT NULL,
  `gia` decimal(10,2) NOT NULL,
  `sltonkho` int(11) NOT NULL,
  `mota` text NOT NULL,
  `anhbia` varchar(255) NOT NULL,
  `trangthai` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `sach`
--

INSERT INTO `sach` (`idsach`, `tensach`, `idtacgia`, `idnhaxuatban`, `idtheloai`, `idctdanhmuc`, `gia`, `sltonkho`, `mota`, `anhbia`, `trangthai`) VALUES
(1, 'Cho tôi xin một vé đi tuổi thơ', 1, 1, 1, 1, 130000.00, 98, 'Tác phẩm kinh điển của Nguyễn Nhật Ánh, tái hiện tuổi thơ sống động. \nNhững trò chơi, ký ức và tình bạn trong trẻo được khắc họa tinh tế. \nCâu chuyện mang đậm hơi thở miền quê Nam Bộ, đầy hoài niệm. \nSách đã chinh phục hàng triệu độc giả qua nhiều thế hệ. \nMột hành trình trở về tuổi thơ mà bất kỳ ai cũng nên đọc.', 'img/cho_toi_xin_mot_ve/bia.jpg', 0),
(2, 'Rừng Na Uy', 2, 2, 4, 1, 120000.00, 49, 'Tiểu thuyết nổi tiếng của Haruki Murakami, kể về tình yêu và cô đơn. \nNhân vật chính Toru Watanabe đối mặt với mất mát và ký ức tuổi trẻ. \nBối cảnh Nhật Bản thập niên 60 được tái hiện đầy cảm xúc. \nLối viết mơ màng, sâu lắng, đậm chất Murakami. \nTác phẩm đã được dịch ra nhiều thứ tiếng và yêu thích toàn cầu.', 'img/rung_na_uy/bia.jpg', 1),
(3, 'Án mạng trên chuyến tàu tốc hành', 3, 3, 3, 3, 95000.00, 75, 'Tác phẩm trinh thám kinh điển của Agatha Christie, không thể bỏ qua. \nThám tử Hercule Poirot giải mã vụ án trên chuyến tàu sang trọng. \nMỗi hành khách đều là nghi phạm, tạo nên những tình tiết gay cấn. \nCốt truyện được xây dựng chặt chẽ với cái kết bất ngờ. \nSách đã được chuyển thể thành phim và kịch nổi tiếng.', 'img/an_mang_tren_tau/bia.jpg', 1),
(4, 'Chí Phèo', 4, 4, 11, 1, 55000.00, 118, 'Kiệt tác văn học hiện thực của Nam Cao, khắc họa số phận bi thảm. \nChí Phèo, một người nông dân bị tha hóa bởi xã hội phong kiến. \nTình yêu với Thị Nở là tia sáng hiếm hoi nhưng cũng đầy bi kịch. \nTác phẩm phê phán sâu sắc sự bất công và tàn nhẫn của xã hội cũ. \nĐây là một trong những tác phẩm quan trọng của văn học Việt Nam.', 'img/chi_pheo/bia.jpg', 1),
(5, 'The Shining', 5, 5, 5, 5, 135000.00, 60, 'Tiểu thuyết kinh dị nổi tiếng của Stephen King, đầy ám ảnh. \nGia đình Torrance bị mắc kẹt trong khách sạn Overlook ma quái. \nNhững hiện tượng siêu nhiên và tâm lý bất ổn đẩy họ vào nguy hiểm. \nLối kể chuyện lôi cuốn, tạo cảm giác rùng rợn đến từng trang. \nSách đã được chuyển thể thành phim kinh điển của Stanley Kubrick.', 'img/the_shinning/bia.jpg', 1),
(6, 'Số đỏ', 6, 6, 1, 1, 85000.00, 89, 'Tác phẩm châm biếm đỉnh cao của Vũ Trọng Phụng, đầy hài hước. \nNhân vật Xuân Tóc Đỏ từ kẻ vô danh trở thành \"người hùng\" xã hội. \nTác phẩm phơi bày sự giả dối và lố lăng của tầng lớp thượng lưu. \nLối viết sắc sảo, giọng văn trào phúng khiến người đọc không thể rời mắt. \nĐây là một trong những tác phẩm tiêu biểu của văn học Việt Nam.', 'img/so_do/bia.jpg', 1),
(7, 'Cosmos', 7, 7, 7, 7, 150000.00, 40, 'Cuốn sách khoa học kinh điển của Carl Sagan, mở ra cánh cửa vũ trụ. \nTác phẩm giải thích các khái niệm phức tạp một cách dễ hiểu. \nTừ lịch sử thiên văn đến tương lai của loài người, sách đều đề cập. \nLối viết truyền cảm hứng, khiến người đọc say mê khám phá khoa học. \nSách đi kèm với series truyền hình nổi tiếng cùng tên.', 'img/comos/bia.jpg', 1),
(8, 'Dế mèn phiêu lưu ký', 8, 8, 9, 9, 65000.00, 179, 'Tác phẩm thiếu nhi nổi tiếng của Tô Hoài, gắn bó với nhiều thế hệ. \nChú dế mèn trải qua hành trình phiêu lưu đầy thú vị và ý nghĩa. \nNhững bài học về tình bạn, lòng dũng cảm được lồng ghép khéo léo. \nLối kể chuyện sinh động, đậm chất dân gian, thu hút trẻ em. \nSách là một phần ký ức tuổi thơ của hàng triệu độc giả Việt Nam.', 'img/de_men_phieu_luu_ky/bia.jpg', 1),
(9, 'Đắc nhân tâm', 9, 9, 10, 10, 110000.00, 138, 'Cuốn sách kỹ năng sống kinh điển của Dale Carnegie, thay đổi cuộc đời. \nTác phẩm hướng dẫn cách xây dựng mối quan hệ và thu phục lòng người. \nNhững lời khuyên thực tế giúp người đọc cải thiện kỹ năng giao tiếp. \nSách đã được dịch ra hàng chục ngôn ngữ, bán hàng triệu bản. \nĐây là cuốn sách gối đầu giường cho bất kỳ ai muốn thành công.', 'img/dac_nhan_tam/bia.jpg', 1),
(10, 'Góc sân và khoảng trời', 10, 10, 12, 9, 45000.00, 161, 'Tập thơ nổi tiếng của Trần Đăng Khoa, viết khi ông mới 8 tuổi. \nNhững vần thơ trong sáng, mộc mạc, tái hiện tuổi thơ làng quê. \nTác phẩm phản ánh thế giới hồn nhiên qua đôi mắt trẻ thơ. \nSự tài năng của \"thần đồng thơ ca\" khiến độc giả kinh ngạc. \nĐây là một trong những tập thơ thiếu nhi xuất sắc của Việt Nam.', 'img/goc_san_va_khoang_troi/bia.jpg', 1),
(11, 'Lược sử thời gian', 11, 1, 7, 7, 160000.00, 30, 'Cuốn sách khoa học nổi tiếng của Stephen Hawking, giải thích về vũ trụ. \nTác phẩm đưa người đọc khám phá thời gian, không gian và lỗ đen. \nLối viết dễ hiểu, dù đề cập đến những khái niệm vật lý phức tạp. \nSách đã truyền cảm hứng cho hàng triệu người yêu khoa học. \nĐây là một trong những tác phẩm bán chạy nhất mọi thời đại.', 'img/luoc_su_thoi_gian/bia.jpg', 0),
(12, 'Nhà giả kim', 2, 2, 1, 1, 90000.00, 80, 'Tiểu thuyết nổi tiếng của Paulo Coelho, kể về hành trình tìm ước mơ. \nNhân vật Santiago đi tìm \"kho báu\" và khám phá ý nghĩa cuộc sống. \nTác phẩm truyền tải thông điệp sâu sắc về việc lắng nghe trái tim. \nLối viết giàu hình ảnh, mang tính triết lý và cảm hứng. \nSách đã bán hàng triệu bản và được yêu thích trên toàn thế giới.', 'img/nha_gia_kim/bia.jpg', 1),
(13, 'Đi tìm lẽ sống', 9, 9, 6, 6, 80000.00, 69, 'Cuốn sách truyền cảm hứng của Viktor Frankl, nói về ý nghĩa cuộc đời. \nTác giả kể lại trải nghiệm sống sót trong trại tập trung Đức Quốc xã. \nSách nhấn mạnh tầm quan trọng của việc tìm kiếm mục đích sống. \nLối viết chân thực, sâu sắc, chạm đến trái tim người đọc. \nĐây là một tác phẩm giúp người đọc vượt qua khó khăn trong cuộc sống.', 'img/di_tim_le_song/bia.jpg', 1),
(14, 'Bố già', 3, 3, 1, 1, 110000.00, 90, 'Tiểu thuyết kinh điển của Mario Puzo, kể về thế giới mafia Ý. \nNhân vật Don Vito Corleone là biểu tượng của quyền lực và lòng trung thành. \nTác phẩm khắc họa sâu sắc tình thân và sự tàn nhẫn của thế giới ngầm. \nLối kể chuyện hấp dẫn, đầy kịch tính và bất ngờ. \nSách đã được chuyển thể thành bộ phim nổi tiếng đoạt giải Oscar.', 'img/bo_gia/bia.jpg', 1),
(15, 'Cô gái đến từ hôm qua', 1, 1, 4, 1, 70000.00, 100, 'Tác phẩm nổi tiếng của Nguyễn Nhật Ánh, đong đầy cảm xúc tuổi trẻ. \nCâu chuyện kể về mối tình đầu trong sáng giữa hai thế hệ. \nBối cảnh Sài Gòn xưa được tái hiện sống động qua từng trang sách. \nLối viết nhẹ nhàng, sâu lắng, khiến người đọc không thể rời mắt. \nSách đã được chuyển thể thành phim, được khán giả yêu thích.', 'img/co_gai_den_tu_hom_qua/bia.jpg', 0),
(16, 'Mắt biếc', 1, 1, 4, 1, 85000.00, 110, 'Tác phẩm đầy cảm xúc của Nguyễn Nhật Ánh, kể về tình yêu đơn phương. \nNhân vật Ngạn yêu Hà Lan qua đôi mắt biếc đầy mê hoặc. \nCâu chuyện mang đến những rung động đầu đời và nỗi buồn sâu lắng. \nLối viết trong trẻo, giàu hình ảnh, chạm đến trái tim người đọc. \nSách đã được chuyển thể thành phim, gây sốt tại Việt Nam.', 'img/mat_biec/bia.jpg', 0),
(17, 'Kafka bên bờ biển', 2, 2, 1, 1, 130000.00, 60, 'Tiểu thuyết kỳ ảo của Haruki Murakami, đầy bí ẩn và sâu sắc. \nHai câu chuyện song song về một thiếu niên bỏ nhà đi và một ông lão lạ. \nTác phẩm đan xen giữa hiện thực và huyền bí, khiến người đọc tò mò. \nLối viết đặc trưng của Murakami, mơ màng và đầy triết lý. \nSách là một trong những kiệt tác của văn học Nhật Bản hiện đại.', 'img/kafka_ben_bo_bien/bia.jpg', 1),
(18, '1Q84', 2, 2, 1, 1, 140000.00, 50, 'Tiểu thuyết đồ sộ của Haruki Murakami, gồm ba phần hấp dẫn. \nCâu chuyện diễn ra trong một thế giới song song đầy bí ẩn. \nNhân vật chính Aomame và Tengo đối mặt với những sự kiện kỳ lạ. \nLối viết phức tạp, đan xen giữa hiện thực và giả tưởng. \nSách là một trong những tác phẩm quan trọng của Murakami.', 'img/1q84/bia.jpg', 1),
(19, 'Những người khốn khổ', 3, 3, 1, 1, 120000.00, 70, 'Kiệt tác văn học của Victor Hugo, kể về số phận những con người bất hạnh. \nNhân vật Jean Valjean từ một tù nhân trở thành người hùng cứu giúp người khác. \nTác phẩm khắc họa sâu sắc xã hội Pháp thế kỷ 19 đầy bất công. \nLối viết giàu cảm xúc, mang tính sử thi và nhân văn. \nSách đã được chuyển thể thành phim và nhạc kịch nổi tiếng.', 'img/nhung_nguoi_khon_kho/bia.jpg', 1),
(20, 'Chiến tranh và hòa bình', 3, 3, 1, 1, 150000.00, 40, 'Tiểu thuyết sử thi của Leo Tolstoy, tái hiện nước Nga thời Napoleon. \nTác phẩm khắc họa số phận của nhiều nhân vật qua chiến tranh và hòa bình. \nCâu chuyện đan xen giữa lịch sử, tình yêu và những câu hỏi triết học. \nLối viết đồ sộ, chi tiết, nhưng đầy cảm xúc và cuốn hút. \nĐây là một trong những kiệt tác vĩ đại nhất của văn học thế giới.', 'img/chien_tranh_va_hoa_binh/bia.jpg', 1),
(21, 'Tiếng chim hót trong bụi mận gai', 3, 3, 4, 1, 95000.00, 80, 'Tiểu thuyết tình cảm nổi tiếng của Colleen McCullough, đầy cảm xúc. \nCâu chuyện kể về tình yêu cấm kỵ giữa Meggie và cha Ralph de Bricassart. \nBối cảnh nước Úc rộng lớn được tái hiện sống động và thơ mộng. \nTác phẩm mang đến những rung động sâu sắc và nỗi buồn day dứt. \nSách đã được chuyển thể thành phim truyền hình nổi tiếng.', 'img/tieng_chim_hot_trong_bui_man_gai/bia.jpg', 1),
(22, 'Ông già và biển cả', 3, 3, 1, 1, 60000.00, 100, 'Tác phẩm kinh điển của Ernest Hemingway, kể về ý chí con người. \nÔng lão Santiago chiến đấu với con cá lớn trong cuộc chiến sinh tồn. \nTác phẩm đề cao tinh thần kiên cường và lòng dũng cảm. \nLối viết ngắn gọn, mạnh mẽ, đậm chất Hemingway. \nSách đã giúp Hemingway nhận giải Nobel Văn học.', 'img/ong_gia_va_bien_ca/bia.jpg', 1),
(23, 'Cuốn theo chiều gió', 3, 3, 4, 1, 125000.00, 60, 'Tiểu thuyết tình cảm nổi tiếng của Margaret Mitchell, đầy kịch tính. \nNhân vật Scarlett O’Hara đối mặt với tình yêu và chiến tranh. \nBối cảnh nước Mỹ thời nội chiến được tái hiện chân thực. \nTác phẩm khắc họa mạnh mẽ cá tính và sự kiên cường của phụ nữ. \nSách đã được chuyển thể thành phim kinh điển, đoạt nhiều giải Oscar.', 'img/cuon_theo_chieu_gio/bia.jpg', 1),
(24, 'Harry Potter và Hòn đá phù thủy', 3, 3, 13, 2, 110000.00, 141, 'Tác phẩm đầu tiên trong series Harry Potter của J.K. Rowling. \nCậu bé Harry Potter khám phá thế giới phép thuật tại trường Hogwarts. \nCuốn sách mở ra hành trình phiêu lưu đầy ma thuật và tình bạn. \nLối viết hấp dẫn, phù hợp với cả trẻ em và người lớn. \nSách đã trở thành hiện tượng văn học toàn cầu.', 'img/harrypotter_va_hon_da_phu_thuy/bia.jpg', 1),
(25, 'Harry Potter và Phòng chứa bí mật', 3, 3, 13, 2, 110000.00, 140, 'Tác phẩm thứ hai trong series Harry Potter, đầy bí ẩn. \nHarry đối mặt với những bí mật đen tối tại trường Hogwarts. \nCâu chuyện về con rắn Basilisk và Phòng chứa bí mật gây hồi hộp. \nTình bạn giữa Harry, Ron và Hermione tiếp tục được khắc họa sâu sắc. \nSách tiếp tục chinh phục độc giả trên toàn thế giới.', 'img/harrypoter_va_phong_chua_bi_mat/bia.jpg', 1),
(26, 'Harry Potter và tên tù nhân ngục Azkaban', 3, 3, 13, 2, 110000.00, 130, 'Tác phẩm thứ ba trong series Harry Potter, đầy cảm xúc. \nHarry đối mặt với Sirius Black, một kẻ đào tẩu từ ngục Azkaban. \nNhững bí mật về gia đình Harry dần được hé lộ qua câu chuyện. \nTác phẩm mang đến nhiều tình tiết bất ngờ và cảm động. \nSách đã được chuyển thể thành phim, được khán giả yêu thích.', 'img/harrypotter_va_dia_nguc_buoi/bia.jpg', 1),
(27, 'Harry Potter và chiếc cốc lửa', 3, 3, 13, 2, 110000.00, 120, 'Tác phẩm thứ tư trong series Harry Potter, đầy kịch tính. \nHarry tham gia giải đấu Tam Pháp Thuật nguy hiểm tại Hogwarts. \nSự trở lại của Chúa tể Voldemort đánh dấu bước ngoặt đen tối. \nCâu chuyện gay cấn với những thử thách phép thuật đầy hấp dẫn. \nSách đã giành được nhiều giải thưởng văn học danh giá.', 'img/harrypotter_va_cbiec_coc_lua/bia.jpg', 1),
(28, 'Harry Potter và Hội Phượng Hoàng', 3, 3, 13, 2, 110000.00, 110, 'Tác phẩm thứ năm trong series Harry Potter, đầy cảm xúc. \nHarry thành lập Hội Phượng Hoàng để chống lại Voldemort. \nNhững mất mát lớn khiến câu chuyện trở nên sâu sắc hơn. \nTác phẩm khắc họa sự trưởng thành của Harry và bạn bè. \nSách tiếp tục là một phần không thể thiếu của series huyền thoại.', 'img/hrpt_va_hoi_phuong_hoang/bia.jpg', 1),
(29, 'Harry Potter và Hoàng tử lai', 3, 3, 13, 2, 110000.00, 100, 'Tác phẩm thứ sáu trong series Harry Potter, đầy bất ngờ. \nHarry khám phá bí mật về quá khứ của Voldemort qua ký ức. \nNhân vật \"Hoàng tử lai\" đóng vai trò quan trọng trong cốt truyện. \nTác phẩm mang đến nhiều tình tiết căng thẳng và cảm động. \nSách chuẩn bị cho cái kết hoành tráng của series.', 'img/hrpt_va_hoang_tu_lai/bia.jpg', 1),
(30, 'Harry Potter và Bảo bối Tử thần', 3, 3, 13, 2, 110000.00, 90, 'Tác phẩm cuối cùng trong series Harry Potter, đầy kịch tính. \nHarry, Ron và Hermione săn lùng Trường Sinh Linh Giá của Voldemort. \nCuộc chiến cuối cùng tại Hogwarts quyết định số phận thế giới phép thuật. \nTác phẩm mang đến cái kết hoàn hảo cho một hành trình dài. \nSách đã trở thành biểu tượng văn học của thế kỷ 21.', 'img/hrpt_va_bao_boi_tu_than/bia.jpg', 1),
(31, 'Chạng vạng', 3, 3, 4, 4, 90000.00, 80, 'Tác phẩm đầu tiên trong series Chạng vạng của Stephenie Meyer. \nBella Swan yêu Edward Cullen, một chàng trai ma cà rồng bí ẩn. \nTình yêu giữa con người và ma cà rồng đầy nguy hiểm và cám dỗ. \nLối viết lãng mạn, cuốn hút, đặc biệt dành cho tuổi teen. \nSách đã được chuyển thể thành phim, gây sốt trên toàn thế giới.', 'img/chang_vang/bia.jpg', 1),
(32, 'Trăng non', 3, 3, 4, 4, 90000.00, 70, 'Tác phẩm thứ hai trong series Chạng vạng, đầy cảm xúc. \nBella rơi vào tuyệt vọng khi Edward rời bỏ cô để bảo vệ cô. \nMối quan hệ với Jacob Black, một người sói, làm phức tạp thêm câu chuyện. \nTác phẩm tiếp tục khám phá tình yêu và sự hy sinh. \nSách là một phần không thể thiếu của series nổi tiếng.', 'img/trang_non/bia.jpg', 1),
(33, 'Nhật thực', 3, 3, 4, 4, 90000.00, 60, 'Tác phẩm thứ ba trong series Chạng vạng, đầy kịch tính. \nBella phải lựa chọn giữa Edward và Jacob trong bối cảnh nguy hiểm. \nMột đội quân ma cà rồng mới sinh gây ra mối đe dọa lớn. \nTác phẩm mang đến những tình tiết gay cấn và cảm xúc mạnh mẽ. \nSách tiếp tục chinh phục người hâm mộ của series.', 'img/nhat_thuc/bia.jpg', 1),
(34, 'Hừng đông', 3, 3, 4, 4, 90000.00, 50, 'Tác phẩm cuối cùng trong series Chạng vạng, đầy bất ngờ. \nBella và Edward đối mặt với những thử thách sau khi kết hôn. \nSự ra đời của Renesmee kéo theo cuộc chiến với gia tộc Volturi. \nTác phẩm mang đến cái kết trọn vẹn cho câu chuyện tình yêu. \nSách đã được chuyển thể thành phim, khép lại series đình đám.', 'img/hung_dong/bia.jpg', 1),
(35, 'Đồi gió hú', 3, 3, 4, 1, 85000.00, 90, 'Tiểu thuyết kinh điển của Emily Brontë, đầy ám ảnh. \nTình yêu mãnh liệt giữa Heathcliff và Catherine Earnshaw gây ra bi kịch. \nBối cảnh vùng đồng hoang Yorkshire được tái hiện sống động. \nTác phẩm khám phá sự đam mê, thù hận và trả thù. \nSách là một trong những kiệt tác của văn học Anh.', 'img/doi_gio_hu/bia.jpg', 1),
(36, 'Jane Eyre', 3, 3, 4, 1, 80000.00, 80, 'Tiểu thuyết nổi tiếng của Charlotte Brontë, kể về hành trình trưởng thành. \nJane Eyre, một cô gái mồ côi, đối mặt với nhiều khó khăn trong cuộc sống. \nTình yêu với ông Rochester đầy thử thách và cảm xúc mãnh liệt. \nTác phẩm đề cao sự tự lập và lòng kiên cường của phụ nữ. \nSách là một trong những tác phẩm kinh điển của văn học Anh.', 'img/jane_eyre/bia.jpg', 1),
(37, 'Bắt trẻ đồng xanh', 3, 3, 1, 1, 70000.00, 100, 'Tác phẩm nổi tiếng của J.D. Salinger, nói về tuổi trẻ nổi loạn. \nNhân vật Holden Caulfield lang thang ở New York sau khi bị đuổi học. \nTác phẩm khắc họa tâm lý phức tạp của một thiếu niên bất mãn. \nLối viết chân thực, giọng văn độc đáo, chạm đến trái tim người đọc. \nSách đã trở thành biểu tượng của văn học Mỹ thế kỷ 20.', 'img/bat_tre_dong_xanh/bia.jpg', 1),
(38, 'Thép đã tôi thế đấy', 3, 3, 1, 1, 75000.00, 90, 'Tiểu thuyết kinh điển của Nikolai Ostrovsky, truyền cảm hứng mạnh mẽ. \nNhân vật Pavel Korchagin vượt qua khó khăn để cống hiến cho lý tưởng. \nTác phẩm ca ngợi tinh thần thép của con người trong thời chiến. \nLối viết giàu cảm xúc, mang tính giáo dục sâu sắc. \nSách đã trở thành biểu tượng của văn học Xô Viết.', 'img/thep_da_toi_the_day/bia.jpg', 1),
(39, 'Những kẻ si tinh', 3, 3, 1, 1, 95000.00, 70, 'Tiểu thuyết nổi tiếng của Victor Hugo, khắc họa xã hội Pháp thế kỷ 19. \nNhân vật Jean Valjean từ tội phạm trở thành người hùng cứu giúp người khác. \nTác phẩm đề cao lòng nhân ái, sự hy sinh và công lý. \nLối viết sử thi, giàu cảm xúc, chạm đến trái tim người đọc. \nSách đã được chuyển thể thành phim và nhạc kịch nổi tiếng.', 'img/nhung_ke_si_tinh/bia.jpg', 1),
(40, 'Thằng gù nhà thờ Đức Bà', 3, 3, 1, 1, 85000.00, 80, 'Tiểu thuyết kinh điển của Victor Hugo, kể về tình yêu và bi kịch. \nQuasimodo, một người gù xấu xí, yêu say đắm nàng Esmeralda. \nBối cảnh Paris thế kỷ 15 được tái hiện sống động và đầy cảm xúc. \nTác phẩm đề cao vẻ đẹp tâm hồn vượt qua định kiến xã hội. \nSách đã được chuyển thể thành phim và nhạc kịch nổi tiếng.', 'img/thang_gu_nha_tho_duc_ba/bia.jpg', 1),
(41, 'Anna Karenina', 3, 3, 1, 1, 130000.00, 50, 'Tiểu thuyết nổi tiếng của Leo Tolstoy, kể về tình yêu và bi kịch. \nAnna Karenina rơi vào mối tình cấm kỵ, dẫn đến những hậu quả đau lòng. \nTác phẩm khắc họa sâu sắc xã hội Nga thế kỷ 19 và tâm lý con người. \nLối viết tinh tế, giàu cảm xúc, khiến người đọc không thể rời mắt. \nSách là một trong những kiệt tác của văn học thế giới.', 'img/anna/bia.jpg', 1),
(42, 'Lolita', 3, 3, 1, 1, 90000.00, 60, 'Tiểu thuyết gây tranh cãi của Vladimir Nabokov, kể về một tình yêu ám ảnh. \nNhân vật Humbert Humbert bị cuốn vào mối quan hệ với cô bé Lolita. \nTác phẩm khám phá tâm lý phức tạp và những ranh giới đạo đức. \nLối viết tinh tế, giàu hình ảnh, nhưng đầy tranh cãi. \nSách đã được chuyển thể thành phim và gây nhiều tranh luận.', 'img/lolita/bia.jpg', 1),
(43, '1984', 3, 3, 2, 2, 80000.00, 100, 'Tiểu thuyết dystopian nổi tiếng của George Orwell, đầy ám ảnh. \nTác phẩm mô tả một xã hội toàn trị, nơi tự do bị bóp nghẹt hoàn toàn. \nNhân vật Winston Smith đấu tranh để giữ gìn nhân tính của mình. \nLối viết sắc sảo, mang tính cảnh báo về quyền lực và kiểm soát. \nSách là một trong những tác phẩm quan trọng của văn học thế kỷ 20.', 'img/1984/bia.jpg', 1),
(44, 'Trại súc vật', 3, 3, 1, 2, 70000.00, 110, 'Tác phẩm châm biếm nổi tiếng của George Orwell, đầy ý nghĩa. \nNhững con vật trong trang trại nổi dậy nhưng rơi vào chế độ độc tài mới. \nTác phẩm là một ẩn dụ sâu sắc về cách mạng và sự tha hóa quyền lực. \nLối viết đơn giản nhưng sắc sảo, khiến người đọc suy ngẫm. \nSách đã trở thành một biểu tượng của văn học chính trị.', 'img/trai_suc_vat/bia.jpg', 1),
(45, 'Fahrenheit 451', 3, 3, 2, 2, 85000.00, 90, 'Tiểu thuyết dystopian của Ray Bradbury, nói về một thế giới không sách. \nNhân vật Guy Montag là lính cứu hỏa chuyên đốt sách nhưng dần thức tỉnh. \nTác phẩm cảnh báo về sự kiểm soát tri thức và mất đi tự do tư duy. \nLối viết giàu hình ảnh, đầy cảm xúc, khiến người đọc suy ngẫm. \nSách là một trong những tác phẩm kinh điển của văn học khoa học viễn tưởng.', 'img/451/bia.jpg', 1),
(46, 'Chúa tể những chiếc nhẫn', 3, 3, 13, 2, 140000.00, 60, 'Tác phẩm kinh điển của J.R.R. Tolkien, mở ra thế giới giả tưởng hùng vĩ. \nFrodo và các bạn đồng hành đối mặt với hiểm nguy để tiêu diệt chiếc nhẫn. \nTác phẩm khắc họa sâu sắc tình bạn, lòng dũng cảm và sự hy sinh. \nLối viết chi tiết, giàu hình ảnh, tạo nên một thế giới sống động. \nSách đã được chuyển thể thành phim bom tấn, đoạt nhiều giải Oscar.', 'img/chua_te_cua_nhung_chiec_nha/bia.jpg', 1),
(47, 'Hobbit', 3, 3, 13, 2, 110000.00, 80, 'Tiền truyện của Chúa tể những chiếc nhẫn, do J.R.R. Tolkien sáng tác. \nBilbo Baggins tham gia hành trình phiêu lưu đầy bất ngờ với nhóm người lùn. \nTác phẩm mang đến những câu chuyện vui nhộn nhưng cũng đầy ý nghĩa. \nLối viết nhẹ nhàng, phù hợp với cả trẻ em và người lớn. \nSách đã được chuyển thể thành phim, được khán giả yêu thích.', 'img/hobbit/bia.jpg', 1),
(48, 'Người đua diều', 3, 3, 1, 1, 95000.00, 70, 'Tiểu thuyết nổi tiếng của Khaled Hosseini, đầy cảm xúc. \nCâu chuyện kể về tình bạn và sự chuộc lỗi của Amir và Hassan. \nBối cảnh Afghanistan đầy biến động được tái hiện chân thực. \nTác phẩm khám phá tình thân, lòng trung thành và sự tha thứ. \nSách đã chinh phục hàng triệu độc giả trên toàn thế giới.', 'img/nguoi_dua_dieu/bia.jpg', 1),
(49, 'Ngàn mặt trời rực rỡ', 3, 3, 1, 1, 100000.00, 60, 'Tác phẩm thứ hai của Khaled Hosseini, kể về số phận phụ nữ Afghanistan. \nMariam và Laila đối mặt với những bất công và đau khổ trong chiến tranh. \nTác phẩm đề cao sức mạnh của tình yêu và sự hy sinh của phụ nữ. \nLối viết cảm động, sâu sắc, khiến người đọc rơi nước mắt. \nSách là một trong những tác phẩm nổi bật của Hosseini.', 'img/ngan_mat_troi_ruc_ro/bia.jpg', 1),
(50, 'Và rồi núi vọng', 3, 3, 1, 1, 105000.00, 50, 'Tác phẩm thứ ba của Khaled Hosseini, kể về tình thân và chia ly. \nHai anh em Abdullah và Pari bị chia cắt, dẫn đến những câu chuyện cảm động. \nBối cảnh Afghanistan qua nhiều thập kỷ được tái hiện đầy chân thực. \nTác phẩm khám phá sự mất mát và tình yêu gia đình. \nSách tiếp tục khẳng định tài năng của Hosseini trong văn học.', 'img/va_roi_nui_vong/bia.jpg', 1),
(51, 'Điều kỳ diệu', 3, 3, 9, 1, 90000.00, 80, 'Tiểu thuyết nổi tiếng của R.J. Palacio, truyền cảm hứng mạnh mẽ. \nAuggie Pullman, một cậu bé bị dị tật bẩm sinh, đối mặt với định kiến. \nTác phẩm đề cao lòng tử tế và sự chấp nhận trong xã hội. \nLối viết nhẹ nhàng, cảm động, phù hợp với mọi lứa tuổi. \nSách đã được chuyển thể thành phim, được khán giả yêu thích.', 'img/dieu_ky_dieu/bia.jpg', 1),
(59, 'đ', 1, 3, NULL, 2, 0.00, 0, 'sdsd', 'img/ANH_SACH_MOI/bia.jpg', 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `tacgia`
--

CREATE TABLE `tacgia` (
  `idtacgia` int(11) NOT NULL,
  `tentacgia` varchar(255) NOT NULL,
  `tieusu` text NOT NULL,
  `trangthai` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `tacgia`
--

INSERT INTO `tacgia` (`idtacgia`, `tentacgia`, `tieusu`, `trangthai`) VALUES
(1, 'Nguyễn Nhật Ánh', 'Nguyễn Nhật Ánh là một trong những nhà văn nổi tiếng nhất Việt Nam, được yêu mến qua các tác phẩm dành cho tuổi trẻ. Ông sinh ngày 7 tháng 5 năm 1955 tại Quảng Nam, từng là giáo viên trước khi chuyển sang viết văn chuyên nghiệp. Các tác phẩm của ông thường mang hơi thở tuổi thơ, đầy hoài niệm và cảm xúc trong sáng. Ông bắt đầu sự nghiệp viết lách từ rất sớm, với nhiều truyện ngắn được đăng trên các báo. Nguyễn Nhật Ánh nổi bật với lối kể chuyện nhẹ nhàng, gần gũi, đậm chất Nam Bộ. Ông đã xuất bản hơn 100 tác phẩm, nhiều trong số đó được chuyển thể thành phim. Tác phẩm tiêu biểu như \"Cho tôi xin một vé đi tuổi thơ\" đã chinh phục hàng triệu độc giả. Ông từng nhận nhiều giải thưởng văn học uy tín trong nước. Ngoài viết văn, ông còn sáng tác thơ và tham gia báo chí. Hiện nay, ông vẫn tiếp tục sáng tác và là thần tượng của nhiều thế hệ bạn đọc.', 1),
(2, 'Haruki Murakami', 'Haruki Murakami là một nhà văn người Nhật Bản nổi tiếng thế giới với phong cách viết độc đáo, pha trộn giữa hiện thực và kỳ ảo. Ông sinh ngày 12 tháng 1 năm 1949 tại Kyoto, từng học ngành kịch nghệ tại Đại học Waseda. Trước khi trở thành nhà văn, ông từng quản lý một quán bar jazz ở Tokyo. Tác phẩm đầu tay \"Lắng nghe gió hát\" ra mắt năm 1979 đã đánh dấu bước ngoặt trong sự nghiệp của ông. Ông thường viết về sự cô đơn, mất mát và những hành trình nội tâm sâu sắc. Các tiểu thuyết như \"Rừng Na Uy\" hay \"Kafka bên bờ biển\" được dịch ra nhiều thứ tiếng và yêu thích toàn cầu. Murakami cũng là một người yêu chạy bộ, từng viết sách về trải nghiệm marathon của mình. Ông được xem là ứng cử viên tiềm năng cho giải Nobel Văn học nhiều năm. Phong cách của ông ảnh hưởng sâu sắc đến văn học hiện đại Nhật Bản. Hiện ông sống kín tiếng và tiếp tục sáng tác đều đặn.', 1),
(3, 'Agatha Christie', 'Agatha Christie, được mệnh danh là \"Nữ hoàng trinh thám\", là nhà văn Anh nổi tiếng nhất trong thể loại tiểu thuyết bí ẩn. Bà sinh ngày 15 tháng 9 năm 1890 tại Torquay, Anh, trong một gia đình trung lưu. Bà bắt đầu viết truyện từ thời Thế chiến I, khi làm việc trong bệnh viện và học về chất độc. Tác phẩm đầu tiên \"Vụ án tại Styles\" giới thiệu nhân vật Hercule Poirot nổi tiếng. Bà đã sáng tạo hơn 80 tiểu thuyết và kịch bản, bán được hàng tỷ bản trên toàn thế giới. Các tác phẩm như \"Án mạng trên chuyến tàu tốc hành\" là kinh điển của văn học trinh thám. Ngoài Poirot, bà còn tạo ra nhân vật Miss Marple, một bà già thông minh phá án. Cuộc đời bà từng gây chú ý với vụ mất tích bí ẩn năm 1926. Bà qua đời năm 1976, để lại di sản văn học đồ sộ. Tác phẩm của bà vẫn được dựng phim và tái bản liên tục đến nay.', 1),
(4, 'Nam Cao', 'Nam Cao là một trong những nhà văn hiện thực xuất sắc nhất của văn học Việt Nam thế kỷ 20. Ông sinh ngày 29 tháng 10 năm 1915 tại Hà Nam, trong một gia đình nông dân nghèo. Trước khi viết văn, ông từng làm nhiều nghề như dạy học, viết báo để mưu sinh. Các tác phẩm của ông phản ánh sâu sắc hiện thực xã hội Việt Nam trước Cách mạng tháng Tám. \"Chí Phèo\" là kiệt tác, khắc họa số phận bi thảm của người nông dân bị tha hóa. Ông có lối viết chân thực, sắc sảo, đậm chất nhân văn và phê phán xã hội. Ngoài truyện ngắn, ông còn viết tiểu thuyết như \"Đời mưa gió\" đầy cảm xúc. Nam Cao hy sinh năm 1951 khi làm nhiệm vụ trong kháng chiến chống Pháp. Di sản của ông vẫn được giảng dạy và nghiên cứu rộng rãi. Ông được truy tặng Giải thưởng Hồ Chí Minh về văn học nghệ thuật.', 1),
(5, 'Stephen King', 'Stephen King là nhà văn kinh dị nổi tiếng nhất thế giới, được mệnh danh là \"Ông hoàng kinh dị\". Ông sinh ngày 21 tháng 9 năm 1947 tại Portland, Maine, Hoa Kỳ. Từ nhỏ, ông đã mê đọc truyện kinh dị và bắt đầu sáng tác khi còn đi học. Tác phẩm đầu tiên \"Carrie\" ra mắt năm 1974 đã đưa tên tuổi ông lên tầm cao mới. Ông nổi tiếng với khả năng xây dựng câu chuyện rùng rợn, ám ảnh nhưng đầy chiều sâu tâm lý. Các tiểu thuyết như \"The Shining\" hay \"It\" đã được chuyển thể thành phim bom tấn. King đã viết hơn 60 tiểu thuyết và hàng trăm truyện ngắn trong sự nghiệp. Ông từng vượt qua nghiện rượu và ma túy để tiếp tục sáng tác. Ngoài kinh dị, ông còn thử sức ở các thể loại khác như khoa học viễn tưởng. Hiện nay, ông vẫn là biểu tượng của văn học đại chúng Mỹ.', 1),
(6, 'Vũ Trọng Phụng', 'Vũ Trọng Phụng là nhà văn Việt Nam xuất sắc với phong cách châm biếm sâu cay và hiện thực. Ông sinh ngày 20 tháng 10 năm 1912 tại Hà Nội, trong một gia đình nghèo khó. Từ nhỏ, ông đã phải nghỉ học để đi làm kiếm sống, từng làm thư ký và viết báo. Tác phẩm \"Số đỏ\" là kiệt tác, phơi bày sự giả dối của xã hội Việt Nam thời thuộc địa. Ông có lối viết sắc bén, hài hước nhưng đầy tính nhân văn và phê phán. Các tiểu thuyết như \"Giông tố\" hay \"Làm đĩ\" cũng gây tiếng vang lớn. Ông mắc bệnh lao phổi và qua đời sớm vào năm 1939, khi mới 27 tuổi. Dù sống ngắn ngủi, ông để lại dấu ấn sâu đậm trong văn học Việt Nam. Tác phẩm của ông được tái bản và nghiên cứu rộng rãi. Ông được xem là \"ông vua phóng sự\" của văn đàn Việt.', 1),
(7, 'Carl Sagan', 'Carl Sagan là nhà khoa học, nhà văn khoa học viễn tưởng nổi tiếng người Mỹ. Ông sinh ngày 9 tháng 11 năm 1934 tại New York, đam mê thiên văn từ nhỏ. Ông từng là giáo sư tại Đại học Cornell và góp phần lớn vào nghiên cứu không gian. Tác phẩm \"Cosmos\" của ông là cuốn sách khoa học bán chạy nhất mọi thời đại. Ông có tài truyền tải kiến thức phức tạp một cách dễ hiểu và cuốn hút. Ngoài viết sách, ông còn dẫn chương trình truyền hình \"Cosmos\", truyền cảm hứng cho hàng triệu người. Sagan tham gia các dự án của NASA như chương trình Voyager. Ông qua đời năm 1996 vì bệnh viêm phổi, để lại di sản khoa học đồ sộ. Ông từng nhận giải Pulitzer cho tác phẩm phi hư cấu. Sagan là biểu tượng của sự kết hợp giữa khoa học và văn học.', 1),
(8, 'Tô Hoài', 'Tô Hoài là nhà văn Việt Nam nổi tiếng với các tác phẩm thiếu nhi và văn học hiện thực. Ông sinh ngày 27 tháng 9 năm 1920 tại Hà Nội, trong một gia đình tiểu tư sản. Từ nhỏ, ông đã thích viết lách và quan sát cuộc sống xung quanh. \"Dế mèn phiêu lưu ký\" là tác phẩm kinh điển, gắn liền với tuổi thơ nhiều thế hệ. Ông có lối viết sinh động, giàu hình ảnh và đậm chất dân gian. Ngoài thiếu nhi, ông còn viết về đời sống Hà Nội qua \"Chuyện cũ Hà Nội\". Tô Hoài tham gia cách mạng và từng làm báo trong kháng chiến chống Pháp. Ông được trao Giải thưởng Hồ Chí Minh về văn học nghệ thuật. Ông qua đời năm 2014, để lại hơn 200 tác phẩm giá trị. Tên tuổi ông mãi là biểu tượng của văn học Việt Nam.', 1),
(9, 'Dale Carnegie', 'Dale Carnegie là tác giả người Mỹ nổi tiếng với các sách kỹ năng sống và giao tiếp. Ông sinh ngày 24 tháng 11 năm 1888 tại Missouri, trong một gia đình nông dân nghèo. Ông từng làm nhiều nghề trước khi trở thành diễn giả và nhà văn. Tác phẩm \"Đắc nhân tâm\" ra đời năm 1936, trở thành sách gối đầu giường của hàng triệu người. Ông có tài phân tích tâm lý và đưa ra lời khuyên thực tế, dễ áp dụng. Carnegie sáng lập các khóa học về kỹ năng giao tiếp, nổi tiếng toàn cầu. Ông tin rằng thành công đến từ cách đối nhân xử thế. Ngoài viết sách, ông còn là nhà đào tạo có tầm ảnh hưởng lớn. Ông qua đời năm 1955, nhưng triết lý của ông vẫn sống mãi. Tác phẩm của ông được dịch ra hàng chục ngôn ngữ trên thế giới.', 1),
(10, 'Trần Đăng Khoa', 'Trần Đăng Khoa là nhà thơ, nhà văn Việt Nam nổi tiếng từ khi còn rất nhỏ. Ông sinh ngày 24 tháng 4 năm 1958 tại Hải Dương, được xem là thần đồng thơ ca. Tập thơ \"Góc sân và khoảng trời\" ra đời khi ông mới 8 tuổi, gây kinh ngạc dư luận. Ông có tài làm thơ mộc mạc, trong sáng, đậm chất làng quê Việt. Ngoài thơ, ông còn viết văn xuôi và tiểu luận sắc sảo, giàu cảm xúc. Trần Đăng Khoa từng là lính trong thời chiến và sau đó làm báo chí. Ông có lối viết gần gũi, phản ánh chân thực cuộc sống và con người Việt Nam. Ông được trao nhiều giải thưởng văn học danh giá trong nước. Hiện nay, ông vẫn sáng tác và tham gia các hoạt động văn hóa. Tên tuổi ông là niềm tự hào của văn học Việt Nam hiện đại.', 1),
(11, 'Stephen Hawking', 'Stephen Hawking là một trong những nhà vật lý lý thuyết và vũ trụ học vĩ đại nhất của thế kỷ 20 và 21. Ông sinh ngày 8 tháng 1 năm 1942 tại Oxford, Anh, trong thời kỳ Thế chiến II. Hawking nổi tiếng với công trình nghiên cứu về lỗ đen và thuyết tương đối, đặc biệt là lý thuyết bức xạ Hawking. Ông tốt nghiệp Đại học Oxford và lấy bằng tiến sĩ tại Cambridge, nơi ông bắt đầu sự nghiệp khoa học xuất sắc. Dù bị chẩn đoán mắc bệnh xơ cứng teo cơ (ALS) năm 21 tuổi và chỉ được tiên lượng sống thêm vài năm, ông đã vượt qua nghịch cảnh để sống và sáng tạo đến năm 2018. Tác phẩm \"Lược sử thời gian\" của ông trở thành sách khoa học bán chạy nhất, đưa vật lý học đến gần công chúng. Hawking sử dụng ghế lăn và giao tiếp qua máy tính do bệnh tật, nhưng trí tuệ của ông không ngừng tỏa sáng. Ông nhận vô số giải thưởng, bao gồm Huân chương Tự do Tổng thống Mỹ. Ông qua đời ngày 14 tháng 3 năm 2018, để lại di sản khoa học và văn học khổng lồ. Hawking là biểu tượng của sự kiên cường và niềm đam mê khám phá vũ trụ.', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `taikhoan_khachhang`
--

CREATE TABLE `taikhoan_khachhang` (
  `idtaikhoan` int(11) NOT NULL,
  `idkhachhang` int(11) NOT NULL,
  `tendangnhap` varchar(255) NOT NULL,
  `matkhau` varchar(255) NOT NULL,
  `trangthai` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `taikhoan_khachhang`
--

INSERT INTO `taikhoan_khachhang` (`idtaikhoan`, `idkhachhang`, `tendangnhap`, `matkhau`, `trangthai`) VALUES
(1, 1, 'nguyenvana', '123456', 1),
(2, 2, 'admin', 'admin', 1),
(4, 11, 'taone', 'taone', 1),
(5, 13, 'thuytien', 'Tien@2208', 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `taikhoan_nhanvien`
--

CREATE TABLE `taikhoan_nhanvien` (
  `idnhanvien` int(11) NOT NULL,
  `TaiKhoan` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `MatKhau` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `Quyen` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `TrangThai` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `taikhoan_nhanvien`
--

INSERT INTO `taikhoan_nhanvien` (`idnhanvien`, `TaiKhoan`, `MatKhau`, `Quyen`, `TrangThai`) VALUES
(1, 'admin', 'admin', 'Quản trị viên', 1),
(2, 'nv01', 'nv01', 'Nhân viên nhập hàng', 1),
(3, 'quanly', 'quanly', 'Quản lý', 0),
(4, 'nv02', 'nv02', 'Nhân viên bán hàng', 1),
(5, 'toidayban', 'hahaha', 'Nhân viên bán hàng', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `theloai`
--

CREATE TABLE `theloai` (
  `idtheloai` int(11) NOT NULL,
  `tentheloai` varchar(255) NOT NULL,
  `trangthai` int(11) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `theloai`
--

INSERT INTO `theloai` (`idtheloai`, `tentheloai`, `trangthai`) VALUES
(1, 'Tiểu thuyết', 1),
(2, 'Khoa học viễn tưởng', 1),
(3, 'Trinh thám', 1),
(4, 'Lãng mạn', 1),
(5, 'Kinh dị', 1),
(6, 'Tự truyện', 1),
(7, 'Khoa học', 1),
(8, 'Lịch sử', 1),
(9, 'Thiếu nhi', 1),
(10, 'Kỹ năng sống', 1),
(11, 'Truyện ngắn', 1),
(12, 'Thơ', 1),
(13, 'Kỳ ảo', 1);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `thongtincuahang`
--

CREATE TABLE `thongtincuahang` (
  `idthongtin` int(11) NOT NULL,
  `diachi` varchar(255) NOT NULL,
  `sodienthoai` varchar(20) NOT NULL,
  `email` varchar(255) NOT NULL,
  `facebook` varchar(255) DEFAULT NULL,
  `tiktok` varchar(255) DEFAULT NULL,
  `tenNH` varchar(255) NOT NULL,
  `stk` varchar(255) NOT NULL,
  `tenChuTK` varchar(255) NOT NULL,
  `anhQrCk` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `thongtincuahang`
--

INSERT INTO `thongtincuahang` (`idthongtin`, `diachi`, `sodienthoai`, `email`, `facebook`, `tiktok`, `tenNH`, `stk`, `tenChuTK`, `anhQrCk`) VALUES
(1, '273, An Dương Vương ,phường 2 , Quận 5, TP Hồ Chí Minh', '0909876543', 'unibook@gmail.com', 'https://www.facebook.com/', 'https://tiktok.com/', 'Vietcombank', '0123456789', 'UniBook', 'img/qrcode/bia.jpg');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `thongtinnhanhang`
--

CREATE TABLE `thongtinnhanhang` (
  `iddiachi` int(11) NOT NULL,
  `idkhachhang` int(11) NOT NULL,
  `thanhpho` varchar(255) NOT NULL,
  `huyen` varchar(255) NOT NULL,
  `xa` varchar(255) NOT NULL,
  `diachi_chitiet` varchar(255) NOT NULL,
  `hotenNgNhan` varchar(255) NOT NULL,
  `sdtNgNhan` varchar(20) NOT NULL,
  `emailNgNhan` varchar(50) DEFAULT NULL,
  `trangthai` int(11) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `thongtinnhanhang`
--

INSERT INTO `thongtinnhanhang` (`iddiachi`, `idkhachhang`, `thanhpho`, `huyen`, `xa`, `diachi_chitiet`, `hotenNgNhan`, `sdtNgNhan`, `emailNgNhan`, `trangthai`) VALUES
(1, 1, 'Hồ Chí Minh', 'Quận 1', 'Phường Bến Nghé', 'ádfsadf', 'ádf', '0123457891', '', 0),
(3, 2, 'Hồ Chí Minh', 'Quận 1', 'Phường Bến Nghé', 'sdsdsd', 'Vũ', '0342362164', '', 1),
(4, 1, 'Hồ Chí Minh', 'Quận 1', 'Phường Bến Nghé', 'gdfg', 'ẻg', '0342362146', '', 0),
(5, 1, 'Tỉnh Quảng Trị', '', 'Xã Triệu Phong', 'sdfsdfsdf', 'Phan Hoàng Vũ', '0387299617', '', 0),
(6, 11, 'Thành phố Hồ Chí Minh', '', 'Xã Hóc Môn', 'a', 'Nghi', '0703217649', '', 0),
(7, 13, 'Thành phố Hồ Chí Minh', '', 'Phường Phú Lâm', 'Cư xá Phú Lâm A', 'Nguyễn Lê Thủy Tiên', '0931458025', '', 0),
(8, 1, 'Tỉnh Hà Tĩnh', '', 'Xã Đức Thịnh', 'mua hàng', 'hân', '0123456789', '', 1);

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `banner`
--
ALTER TABLE `banner`
  ADD PRIMARY KEY (`idbanner`);

--
-- Chỉ mục cho bảng `checkout_payment_attempts`
--
ALTER TABLE `checkout_payment_attempts`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_checkout_attempt` (`checkout_id`,`attempt_no`),
  ADD UNIQUE KEY `uq_checkout_txn` (`txn_ref`),
  ADD UNIQUE KEY `uq_checkout_gateway_txn` (`transaction_no`);

--
-- Chỉ mục cho bảng `checkout_sessions`
--
ALTER TABLE `checkout_sessions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_checkout_request` (`customer_id`,`request_key`),
  ADD UNIQUE KEY `uq_checkout_invoice` (`invoice_id`),
  ADD KEY `ix_checkout_customer` (`customer_id`,`status`),
  ADD KEY `address_id` (`address_id`);

--
-- Chỉ mục cho bảng `chitietdanhmuc`
--
ALTER TABLE `chitietdanhmuc`
  ADD PRIMARY KEY (`idchitietdanhmuc`),
  ADD KEY `fk_iddanhmuc` (`iddanhmuc`);

--
-- Chỉ mục cho bảng `chitiethoadon`
--
ALTER TABLE `chitiethoadon`
  ADD PRIMARY KEY (`idchitiethoadon`),
  ADD KEY `fk_idhoadon` (`idhoadon`),
  ADD KEY `fk_idsach` (`idsach`);

--
-- Chỉ mục cho bảng `chitietphieunhap`
--
ALTER TABLE `chitietphieunhap`
  ADD PRIMARY KEY (`idchitietphieunhap`),
  ADD KEY `fk_idphieunhap` (`idphieunhap`),
  ADD KEY `fk_idsach1` (`idsach`);

--
-- Chỉ mục cho bảng `danhmuc`
--
ALTER TABLE `danhmuc`
  ADD PRIMARY KEY (`iddanhmuc`);

--
-- Chỉ mục cho bảng `giohang`
--
ALTER TABLE `giohang`
  ADD PRIMARY KEY (`idgiohang`),
  ADD KEY `fk_idkhachhang3` (`idkhachhang`),
  ADD KEY `fk_idsach5` (`idsach`);

--
-- Chỉ mục cho bảng `hinhanhsach`
--
ALTER TABLE `hinhanhsach`
  ADD PRIMARY KEY (`idhinhanh`),
  ADD KEY `fk_idsach2` (`idsach`);

--
-- Chỉ mục cho bảng `hoadon`
--
ALTER TABLE `hoadon`
  ADD PRIMARY KEY (`idhoadon`),
  ADD KEY `fk_idkhachhang` (`idkhachhang`),
  ADD KEY `fk_idnhanvien` (`idnhanvien`),
  ADD KEY `fk_iddiachi` (`iddiachi`);

--
-- Chỉ mục cho bảng `khachhang`
--
ALTER TABLE `khachhang`
  ADD PRIMARY KEY (`idkhachhang`);

--
-- Chỉ mục cho bảng `nhacungcap`
--
ALTER TABLE `nhacungcap`
  ADD PRIMARY KEY (`idnhacungcap`);

--
-- Chỉ mục cho bảng `nhanvien`
--
ALTER TABLE `nhanvien`
  ADD PRIMARY KEY (`idnhanvien`),
  ADD KEY `fk_chucvu_nhanvien` (`chucvu`);

--
-- Chỉ mục cho bảng `nhaxuatban`
--
ALTER TABLE `nhaxuatban`
  ADD PRIMARY KEY (`idnhaxuatban`);

--
-- Chỉ mục cho bảng `order_cancel_requests`
--
ALTER TABLE `order_cancel_requests`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_id` (`order_id`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Chỉ mục cho bảng `order_refunds`
--
ALTER TABLE `order_refunds`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `order_id` (`order_id`),
  ADD UNIQUE KEY `payment_id` (`payment_id`),
  ADD UNIQUE KEY `request_id` (`request_id`);

--
-- Chỉ mục cho bảng `phanquyen`
--
ALTER TABLE `phanquyen`
  ADD PRIMARY KEY (`Quyen`);

--
-- Chỉ mục cho bảng `phieunhap`
--
ALTER TABLE `phieunhap`
  ADD PRIMARY KEY (`idphieunhap`),
  ADD KEY `fk_idnhacungcap` (`idnhacungcap`),
  ADD KEY `fk_idnhanvien1` (`idnhanvien`);

--
-- Chỉ mục cho bảng `product_reviews`
--
ALTER TABLE `product_reviews`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_order_book_review` (`order_id`,`book_id`),
  ADD KEY `ix_review_book_date` (`book_id`,`created_at`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Chỉ mục cho bảng `product_review_images`
--
ALTER TABLE `product_review_images`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `filename` (`filename`),
  ADD KEY `review_id` (`review_id`);

--
-- Chỉ mục cho bảng `sach`
--
ALTER TABLE `sach`
  ADD PRIMARY KEY (`idsach`),
  ADD KEY `fk_idnhaxuatban` (`idnhaxuatban`),
  ADD KEY `fk_idtacgia` (`idtacgia`),
  ADD KEY `fk_idtheloai` (`idtheloai`),
  ADD KEY `fk_iddanhmuc1` (`idctdanhmuc`);

--
-- Chỉ mục cho bảng `tacgia`
--
ALTER TABLE `tacgia`
  ADD PRIMARY KEY (`idtacgia`);

--
-- Chỉ mục cho bảng `taikhoan_khachhang`
--
ALTER TABLE `taikhoan_khachhang`
  ADD PRIMARY KEY (`idtaikhoan`),
  ADD KEY `fk_tk_khachhang` (`idkhachhang`);

--
-- Chỉ mục cho bảng `taikhoan_nhanvien`
--
ALTER TABLE `taikhoan_nhanvien`
  ADD PRIMARY KEY (`idnhanvien`),
  ADD KEY `fk_quyen` (`Quyen`);

--
-- Chỉ mục cho bảng `theloai`
--
ALTER TABLE `theloai`
  ADD PRIMARY KEY (`idtheloai`);

--
-- Chỉ mục cho bảng `thongtincuahang`
--
ALTER TABLE `thongtincuahang`
  ADD PRIMARY KEY (`idthongtin`);

--
-- Chỉ mục cho bảng `thongtinnhanhang`
--
ALTER TABLE `thongtinnhanhang`
  ADD PRIMARY KEY (`iddiachi`),
  ADD KEY `fk_khachhang_nhanhang` (`idkhachhang`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `banner`
--
ALTER TABLE `banner`
  MODIFY `idbanner` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `checkout_payment_attempts`
--
ALTER TABLE `checkout_payment_attempts`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT cho bảng `checkout_sessions`
--
ALTER TABLE `checkout_sessions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT cho bảng `chitietdanhmuc`
--
ALTER TABLE `chitietdanhmuc`
  MODIFY `idchitietdanhmuc` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT cho bảng `chitiethoadon`
--
ALTER TABLE `chitiethoadon`
  MODIFY `idchitiethoadon` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=87;

--
-- AUTO_INCREMENT cho bảng `chitietphieunhap`
--
ALTER TABLE `chitietphieunhap`
  MODIFY `idchitietphieunhap` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `danhmuc`
--
ALTER TABLE `danhmuc`
  MODIFY `iddanhmuc` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `giohang`
--
ALTER TABLE `giohang`
  MODIFY `idgiohang` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=103;

--
-- AUTO_INCREMENT cho bảng `hinhanhsach`
--
ALTER TABLE `hinhanhsach`
  MODIFY `idhinhanh` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=264;

--
-- AUTO_INCREMENT cho bảng `hoadon`
--
ALTER TABLE `hoadon`
  MODIFY `idhoadon` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=70;

--
-- AUTO_INCREMENT cho bảng `khachhang`
--
ALTER TABLE `khachhang`
  MODIFY `idkhachhang` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT cho bảng `nhacungcap`
--
ALTER TABLE `nhacungcap`
  MODIFY `idnhacungcap` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `nhanvien`
--
ALTER TABLE `nhanvien`
  MODIFY `idnhanvien` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `nhaxuatban`
--
ALTER TABLE `nhaxuatban`
  MODIFY `idnhaxuatban` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT cho bảng `order_cancel_requests`
--
ALTER TABLE `order_cancel_requests`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT cho bảng `order_refunds`
--
ALTER TABLE `order_refunds`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `phieunhap`
--
ALTER TABLE `phieunhap`
  MODIFY `idphieunhap` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT cho bảng `product_reviews`
--
ALTER TABLE `product_reviews`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT cho bảng `product_review_images`
--
ALTER TABLE `product_review_images`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT cho bảng `sach`
--
ALTER TABLE `sach`
  MODIFY `idsach` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT cho bảng `tacgia`
--
ALTER TABLE `tacgia`
  MODIFY `idtacgia` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT cho bảng `taikhoan_khachhang`
--
ALTER TABLE `taikhoan_khachhang`
  MODIFY `idtaikhoan` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `taikhoan_nhanvien`
--
ALTER TABLE `taikhoan_nhanvien`
  MODIFY `idnhanvien` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT cho bảng `theloai`
--
ALTER TABLE `theloai`
  MODIFY `idtheloai` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT cho bảng `thongtincuahang`
--
ALTER TABLE `thongtincuahang`
  MODIFY `idthongtin` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT cho bảng `thongtinnhanhang`
--
ALTER TABLE `thongtinnhanhang`
  MODIFY `iddiachi` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `checkout_payment_attempts`
--
ALTER TABLE `checkout_payment_attempts`
  ADD CONSTRAINT `checkout_payment_attempts_ibfk_1` FOREIGN KEY (`checkout_id`) REFERENCES `checkout_sessions` (`id`);

--
-- Các ràng buộc cho bảng `checkout_sessions`
--
ALTER TABLE `checkout_sessions`
  ADD CONSTRAINT `checkout_sessions_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `khachhang` (`idkhachhang`),
  ADD CONSTRAINT `checkout_sessions_ibfk_2` FOREIGN KEY (`address_id`) REFERENCES `thongtinnhanhang` (`iddiachi`),
  ADD CONSTRAINT `checkout_sessions_ibfk_3` FOREIGN KEY (`invoice_id`) REFERENCES `hoadon` (`idhoadon`);

--
-- Các ràng buộc cho bảng `chitietdanhmuc`
--
ALTER TABLE `chitietdanhmuc`
  ADD CONSTRAINT `fk_iddanhmuc` FOREIGN KEY (`iddanhmuc`) REFERENCES `danhmuc` (`iddanhmuc`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `chitiethoadon`
--
ALTER TABLE `chitiethoadon`
  ADD CONSTRAINT `fk_idhoadon` FOREIGN KEY (`idhoadon`) REFERENCES `hoadon` (`idhoadon`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_idsach` FOREIGN KEY (`idsach`) REFERENCES `sach` (`idsach`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `chitietphieunhap`
--
ALTER TABLE `chitietphieunhap`
  ADD CONSTRAINT `fk_idphieunhap` FOREIGN KEY (`idphieunhap`) REFERENCES `phieunhap` (`idphieunhap`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_idsach1` FOREIGN KEY (`idsach`) REFERENCES `sach` (`idsach`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `giohang`
--
ALTER TABLE `giohang`
  ADD CONSTRAINT `fk_idkhachhang3` FOREIGN KEY (`idkhachhang`) REFERENCES `khachhang` (`idkhachhang`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_idsach5` FOREIGN KEY (`idsach`) REFERENCES `sach` (`idsach`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `hinhanhsach`
--
ALTER TABLE `hinhanhsach`
  ADD CONSTRAINT `fk_idsach2` FOREIGN KEY (`idsach`) REFERENCES `sach` (`idsach`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `hoadon`
--
ALTER TABLE `hoadon`
  ADD CONSTRAINT `fk_iddiachi` FOREIGN KEY (`iddiachi`) REFERENCES `thongtinnhanhang` (`iddiachi`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_idkhachhang` FOREIGN KEY (`idkhachhang`) REFERENCES `khachhang` (`idkhachhang`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_idnhanvien` FOREIGN KEY (`idnhanvien`) REFERENCES `nhanvien` (`idnhanvien`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `nhanvien`
--
ALTER TABLE `nhanvien`
  ADD CONSTRAINT `fk_chucvu_nhanvien` FOREIGN KEY (`chucvu`) REFERENCES `phanquyen` (`Quyen`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `order_cancel_requests`
--
ALTER TABLE `order_cancel_requests`
  ADD CONSTRAINT `order_cancel_requests_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `hoadon` (`idhoadon`),
  ADD CONSTRAINT `order_cancel_requests_ibfk_2` FOREIGN KEY (`customer_id`) REFERENCES `khachhang` (`idkhachhang`);

--
-- Các ràng buộc cho bảng `order_refunds`
--
ALTER TABLE `order_refunds`
  ADD CONSTRAINT `order_refunds_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `hoadon` (`idhoadon`),
  ADD CONSTRAINT `order_refunds_ibfk_2` FOREIGN KEY (`payment_id`) REFERENCES `checkout_payment_attempts` (`id`);

--
-- Các ràng buộc cho bảng `phieunhap`
--
ALTER TABLE `phieunhap`
  ADD CONSTRAINT `fk_idnhacungcap` FOREIGN KEY (`idnhacungcap`) REFERENCES `nhacungcap` (`idnhacungcap`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_idnhanvien1` FOREIGN KEY (`idnhanvien`) REFERENCES `nhanvien` (`idnhanvien`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `product_reviews`
--
ALTER TABLE `product_reviews`
  ADD CONSTRAINT `product_reviews_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `hoadon` (`idhoadon`),
  ADD CONSTRAINT `product_reviews_ibfk_2` FOREIGN KEY (`customer_id`) REFERENCES `khachhang` (`idkhachhang`),
  ADD CONSTRAINT `product_reviews_ibfk_3` FOREIGN KEY (`book_id`) REFERENCES `sach` (`idsach`);

--
-- Các ràng buộc cho bảng `product_review_images`
--
ALTER TABLE `product_review_images`
  ADD CONSTRAINT `product_review_images_ibfk_1` FOREIGN KEY (`review_id`) REFERENCES `product_reviews` (`id`);

--
-- Các ràng buộc cho bảng `sach`
--
ALTER TABLE `sach`
  ADD CONSTRAINT `fk_iddanhmuc1` FOREIGN KEY (`idctdanhmuc`) REFERENCES `chitietdanhmuc` (`idchitietdanhmuc`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_idnhaxuatban` FOREIGN KEY (`idnhaxuatban`) REFERENCES `nhaxuatban` (`idnhaxuatban`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_idtacgia` FOREIGN KEY (`idtacgia`) REFERENCES `tacgia` (`idtacgia`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_idtheloai` FOREIGN KEY (`idtheloai`) REFERENCES `theloai` (`idtheloai`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `taikhoan_khachhang`
--
ALTER TABLE `taikhoan_khachhang`
  ADD CONSTRAINT `fk_tk_khachhang` FOREIGN KEY (`idkhachhang`) REFERENCES `khachhang` (`idkhachhang`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `taikhoan_nhanvien`
--
ALTER TABLE `taikhoan_nhanvien`
  ADD CONSTRAINT `fk_nhanvien` FOREIGN KEY (`idnhanvien`) REFERENCES `nhanvien` (`idnhanvien`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_quyen` FOREIGN KEY (`Quyen`) REFERENCES `phanquyen` (`Quyen`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Các ràng buộc cho bảng `thongtinnhanhang`
--
ALTER TABLE `thongtinnhanhang`
  ADD CONSTRAINT `fk_khachhang_nhanhang` FOREIGN KEY (`idkhachhang`) REFERENCES `khachhang` (`idkhachhang`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
