# BÁO CÁO Ý TƯỞNG, KỊCH BẢN & PHẠM VI THAY ĐỔI: QUY TRÌNH HOÀN TIỀN THỦ CÔNG

---

## 1. Bối cảnh & Lý do chuyển sang quy trình hoàn tiền thủ công

- **Vấn đề trước đây:** Hệ thống gọi trực tiếp API hoàn tiền (`refund` / `querydr`) sang **VNPay Sandbox**. Tuy nhiên trên môi trường test Sandbox của VNPay, giao dịch hoàn tiền không phản ánh dòng tiền thực tế, thường xuyên treo ở trạng thái *"Kiểm tra hoàn tiền"* và phát sinh quá nhiều tham số kỹ thuật phức tạp khi trình bày/kiểm thử.
- **Giải pháp mới:** Chuyển sang **quy trình hoàn tiền thủ công có phân công & lưu vết trách nhiệm nhân viên** — đơn giản, minh bạch, dễ kiểm chứng thực tế trên cả giao diện lẫn Database:
  1. Mọi đơn đã thanh toán VNPAY khi khách yêu cầu hủy đều phải qua **Nhân viên quản lý đơn hàng (`QLDonHang`)** duyệt.
  2. Hệ thống tự động ghi nhận **nhân viên bấm duyệt** làm người chịu trách nhiệm hoàn tiền và hiển thị **Tên + SĐT/Zalo** của nhân viên đó cho khách hàng liên hệ.
  3. Cuối ngày, Admin xuất **danh sách đơn chờ hoàn tiền (Excel)** chia sẵn tổng tiền theo từng nhân viên gửi cho **Kế toán** cấp tiền.
  4. Sau khi chuyển tiền trả khách xong, nhân viên bấm **Xác nhận hoàn tiền** trên hệ thống để đóng hoàn tất giao dịch và tránh kế toán chi trùng ngày hôm sau.

---

## 2. Kịch bản nghiệp vụ đầy đủ

```mermaid
flowchart TD
    A["Khách hàng bấm Hủy đơn"] --> B{"Hình thức & Trạng thái?"}
    B -->|"COD ở trạng thái Chờ xác nhận (0)"| C["Hệ thống tự hủy ngay (APPROVED) & Hoàn kho"]
    B -->|"COD Đang giao (1) hoặc VNPAY đã thanh toán (PAID)"| D["Tạo yêu cầu hủy (PENDING) chờ Admin/NV duyệt"]
    D --> E["Nhân viên QLDonHang bấm Duyệt hủy"]
    E --> F["Hoàn kho 1 lần + Tạo order_refunds (QUEUED) + Lưu staff_id của NV duyệt"]
    F --> G["Phía User hiện: Chờ hoàn tiền + Tên & SĐT/Zalo của NV phụ trách"]
    G --> H["Cuối ngày: Admin xuất Excel Danh sách hoàn tiền gửi Kế toán"]
    H --> I["Kế toán chuyển tổng tiền theo từng NV phụ trách"]
    I --> J["Hôm sau: NV hoàn tiền cho khách & bấm 'Xác nhận hoàn tiền' trên Admin"]
    J --> K["Cập nhật order_refunds = SUCCEEDED, hoadon = REFUNDED, lưu người xác nhận & ghi chú"]
```

### Tình huống 1: Khách hủy đơn COD chưa giao (`trangthai = 0`)
- **Hành động:** Khách vào *Lịch sử mua hàng* → bấm **Hủy đơn** → nhập lý do.
- **Kết quả:** Vì chưa thu tiền và chưa giao hàng, hệ thống **hủy ngay lập tức** (`APPROVED`), cộng lại tồn kho sách (`sltonkho`), không phát sinh bước hoàn tiền.

### Tình huống 2: Khách hủy đơn đã thanh toán VNPAY (`PAID`) — kể cả `trangthai = 0` hay `1`
1. **Bước 1 — Khách gửi yêu cầu hủy:**
   - Khách bấm **Hủy đơn / Yêu cầu hủy** và nhập lý do (VD: *"Đặt nhầm sách"*).
   - Hệ thống **không tự hủy bỏ trống người phụ trách**, mà đưa đơn về trạng thái **`Đang chờ duyệt hủy`** (`order_cancel_requests.status = 'PENDING'`).
2. **Bước 2 — Nhân viên quản lý đơn hàng duyệt hủy:**
   - Nhân viên có quyền `QLDonHang` đăng nhập Admin (session lưu sẵn `$_SESSION['idnhanvien']`).
   - Tại trang *Quản lý đơn hàng*, nhân viên bấm vào **`Đang chờ xét duyệt hủy`**, xem lý do của khách, nhập ghi chú duyệt rồi bấm **Duyệt hủy**.
   - Hệ thống thực hiện trong 1 transaction:
     - Cộng trả lại tồn kho 1 lần (`stock_deducted = 0`).
     - Chuyển trạng thái đơn sang `Đã hủy (3)`.
     - Tạo bản ghi `order_refunds` với `status = 'QUEUED'` (Chờ hoàn tiền) và lưu **`staff_id` = ID nhân viên vừa bấm duyệt**.
3. **Bước 3 — Khách hàng xem thông tin liên hệ hoàn tiền:**
   - Khi vào *Lịch sử mua hàng*, khách thấy ngay dòng thông báo:
     > *"Chờ hoàn tiền — Liên hệ NV: [Tên nhân viên] · SĐT/Zalo: [SĐT nhân viên] (kèm mã đơn #ID)"*
   - Khách chủ động nhắn Zalo / gọi điện cho nhân viên đó gửi thông tin nhận lại tiền.
   - *(Trường hợp ngoại lệ nếu có đơn cũ chưa gán `staff_id`, hệ thống hiển thị nhắc khách liên hệ SĐT cửa hàng `thongtincuahang.sodienthoai` nếu sau 3 ngày chưa nhận được tiền).*
4. **Bước 4 — Cuối ngày Admin xuất Excel gửi Kế toán:**
   - Cuối ngày, Admin vào trang *Quản lý đơn hàng* → bấm nút **Xuất DS hoàn tiền (Excel)**.
   - Hệ thống xuất file `Danh_Sach_Hoan_Tien_YYYYMMDD.xlsx` gồm **2 sheet**:
     - **`ChoHoanTien`:** Gồm tất cả đơn `QUEUED`, kể cả đơn tồn từ trước, mỗi đơn một dòng, có thông tin khách, số tiền, mã/tên/SĐT người duyệt hủy, ngày giờ duyệt và ghi chú. Có tổng tiền và số đơn chờ hoàn riêng.
     - **`DaHoanTien`:** Chỉ gồm đơn `SUCCEEDED`, mỗi đơn một dòng. Giữ riêng mã/tên/SĐT người duyệt hủy và người xác nhận hoàn, ngày giờ duyệt, ngày giờ hoàn và ghi chú hoàn. Có tổng tiền và số đơn đã hoàn riêng. Ngày giờ hiển thị `dd/mm/yyyy HH:mm`, giờ Việt Nam; ngày đặt được giữ riêng. Mỗi đơn chỉ nằm ở một sheet; đơn vừa hoàn chuyển sang sheet đã hoàn trong lần xuất mới. Dữ liệu cũ thiếu người duyệt được để chưa gán, không lấy người hoàn thay thế.
   - Kế toán dùng sheet chờ hoàn để đối soát khoản còn phải hoàn và người phụ trách; sheet đã hoàn để đối chiếu khoản đã hoàn, không tính lại vào khoản chờ hoàn.
   - Sheet **`DaHoanTien` mặc định chỉ lấy 7 ngày gần nhất**, tính theo `order_refunds.refunded_at`, từ thời điểm bấm xuất lùi đúng 7 ngày đến lúc xuất (giờ Việt Nam). Ví dụ xuất lúc 10:00 ngày 07/12 thì lấy từ 10:00 ngày 30/11 đến 10:00 ngày 07/12. Không có ô chọn ngày. Đơn thiếu ngày hoàn hoặc có ngày hoàn ngoài khoảng này không nằm trong sheet đã hoàn; dữ liệu vẫn giữ trong DB.
5. **Bước 5 — Nhân viên hoàn tiền xong và Xác nhận hoàn tất:**
   - Sau khi chuyển tiền cho khách xong, nhân viên vào Admin → bấm nút **Xác nhận hoàn tiền** trên đơn tương ứng.
   - Popup hiển thị sẵn Mã đơn, Khách hàng, Số tiền hoàn; nhân viên nhập 1 dòng **ghi chú đối soát** (VD: *"Đã CK hoàn qua ZaloPay / VCB ngày..."*) rồi bấm **Xác nhận đã hoàn tiền**.
   - Hệ thống cập nhật:
     - `order_refunds.status = 'SUCCEEDED'`
     - `order_refunds.staff_id` = ID nhân viên đang đăng nhập bấm xác nhận
     - `order_refunds.refund_note` = ghi chú chuyển khoản
     - `order_refunds.refunded_at` = thời điểm xác nhận
     - `hoadon.trangthai_thanhtoan = 'REFUNDED'`
   - **Kết quả cuối cùng:**
     - Phía **User** hiển thị màu xanh: **`Đã hoàn tiền ([Thời gian]) — [Ghi chú]`**.
     - Phía **Admin** hiển thị 1 dòng `Đã hoàn tiền` kèm tên nhân viên hoàn, thời gian và ghi chú.
     - Đơn đã hoàn trong 7 ngày gần nhất **vẫn xuất được bằng nút Excel hiện tại**, kể cả khi không còn đơn nào chờ hoàn. Nó chỉ được cộng vào tổng đã hoàn, không còn nằm trong tổng chờ hoàn cần cấp tiền. Không bắt buộc tải Excel trước khi xác nhận hoàn tiền.

### Tình huống 3: Nhân viên từ chối yêu cầu hủy (đơn đang giao `trangthai = 1`)
- Nhân viên bấm **Từ chối hủy** và nhập lý do → đơn giữ nguyên trạng thái đang giao, không hoàn kho và không tạo bản ghi hoàn tiền.

---

## 3. Hướng dẫn tra cứu dữ liệu trong Database (`webbansach`)

Nếu bạn muốn kiểm tra trực tiếp trong **phpMyAdmin**, dữ liệu hủy đơn và hoàn tiền nằm ở **2 bảng riêng biệt**:

### Bảng 1: `order_cancel_requests` (Lý do hủy đơn của khách & ghi chú duyệt của nhân viên)
| Cột | Ý nghĩa |
|---|---|
| `order_id` | Mã hóa đơn (`hoadon.idhoadon`) |
| `customer_id` | Mã khách hàng gửi yêu cầu |
| `status` | `PENDING` (chờ duyệt) / `APPROVED` (đã duyệt) / `REJECTED` (từ chối) |
| `reason` | **Lý do khách hàng nhập khi yêu cầu hủy đơn** |
| `decision_note` | **Ghi chú của nhân viên khi bấm Duyệt hủy / Từ chối** |
| `staff_id` | ID nhân viên đã duyệt/từ chối yêu cầu hủy |
| `created_at` / `decided_at` | Thời điểm khách gửi yêu cầu / thời điểm nhân viên duyệt |

### Bảng 2: `order_refunds` (Trạng thái hoàn tiền & nhân viên chịu trách nhiệm hoàn tiền)
| Cột | Ý nghĩa |
|---|---|
| `order_id` | Mã hóa đơn (`hoadon.idhoadon`) |
| `payment_id` | Liên kết giao dịch VNPAY gốc (`checkout_payment_attempts.id`) |
| `amount` | Số tiền cần hoàn trả (VNĐ) |
| `staff_id` *(mới)* | **ID nhân viên chịu trách nhiệm hoàn tiền** (lấy từ nhân viên duyệt hủy, và cập nhật theo nhân viên bấm xác nhận hoàn tiền) |
| `refund_note` *(mới)* | **Ghi chú hoàn tiền** (kênh chuyển khoản / mã giao dịch nhân viên nhập khi xác nhận hoàn tiền) |
| `refunded_at` *(mới)* | **Thời điểm nhân viên xác nhận hoàn tiền thành công** |
| `status` | `QUEUED` (Chờ hoàn tiền thủ công) / `SUCCEEDED` (Đã hoàn tiền xong) |

**Câu SQL tra cứu nhanh cả 2 bảng cho 1 đơn hàng (vd đơn `#73`):**
```sql
SELECT h.idhoadon, h.phuongthuctt, h.trangthai, h.trangthai_thanhtoan,
       c.reason AS ly_do_khach_huy, c.decision_note AS ghi_chu_duyet_huy,
       r.amount AS so_tien_hoan, r.status AS trang_thai_hoan_tien,
       r.staff_id AS id_nv_hoan, nv.ten AS ten_nv_hoan,
       r.refund_note AS ghi_chu_hoan_tien, r.refunded_at
FROM hoadon h
LEFT JOIN order_cancel_requests c ON c.order_id = h.idhoadon
LEFT JOIN order_refunds r ON r.order_id = h.idhoadon
LEFT JOIN nhanvien nv ON nv.idnhanvien = r.staff_id
WHERE h.idhoadon = 73;
```

---

## 4. Tóm tắt luồng xử lý kỹ thuật (Backend & Frontend)

1. **Khách hàng bấm hủy đơn:**
   - Nếu là **đơn COD ở trạng thái `0` (Chờ xác nhận)**: Hệ thống tự duyệt hủy ngay (`APPROVED`) và hoàn tồn kho.
   - Nếu là **đơn VNPAY đã thanh toán (`PAID`)** (dù đang ở `trangthai = 0` hay `1`): Hệ thống luôn chuyển sang **`PENDING` (Chờ duyệt hủy)** để nhân viên quản lý đơn hàng đứng ra duyệt và chịu trách nhiệm hoàn tiền.
2. **Nhân viên quản lý đơn hàng (`QLDonHang`) duyệt hủy:**
   - Khi bấm **Duyệt hủy**, hệ thống hoàn tồn kho 1 lần, ghi `order_refunds.status = 'QUEUED'` và lưu `staff_id = $_SESSION['idnhanvien']` (không gọi API hoàn tiền VNPay).
   - **Phía Khách hàng (`lichsu-muahang.php`)**: Hiển thị tên + SĐT/Zalo của nhân viên duyệt hủy (kèm mã đơn `#ID`) để khách chủ động liên hệ nhận hoàn tiền. *(Nếu có đơn cũ chưa gán nhân viên, hiển thị SĐT cửa hàng `thongtincuahang.sodienthoai` sau 3 ngày).*
3. **Cuối ngày Admin xuất danh sách cho Kế toán:**
   - Bấm **Xuất DS hoàn tiền (Excel)** trên trang Quản lý đơn hàng → tải file `Danh_Sach_Hoan_Tien_YYYYMMDD.xlsx` gồm 2 sheet:
     - `ChoHoanTien`: các đơn `QUEUED`, mỗi đơn một dòng, tổng riêng.
     - `DaHoanTien`: các đơn `SUCCEEDED`, mỗi đơn một dòng, đủ người/ngày duyệt và người/ngày hoàn, tổng riêng.
4. **Hôm sau nhân viên hoàn tiền xong & xác nhận:**
   - Nhân viên bấm **Xác nhận hoàn tiền** trên đơn đó → nhập ghi chú chuyển khoản → lưu `status = 'SUCCEEDED'`, `staff_id`, `refund_note`, `refunded_at` và cập nhật `hoadon.trangthai_thanhtoan = 'REFUNDED'`.
   - Đơn đã xác nhận sẽ tự động loại khỏi danh sách xuất Excel ngày tiếp theo để tránh kế toán chi trùng.

---

## 5. Phạm vi các file đã chỉnh sửa

| Khu vực | File | Nội dung thay đổi |
|---|---|---|
| **Database** | Bảng `order_refunds` | Thêm 3 cột: `staff_id`, `refund_note`, `refunded_at` |
| **Nghiệp vụ chung** | `payment/private/AfterSales.php` | - `requestCancel()`: đơn VNPAY `PAID` ở `trangthai = 0` vẫn đưa về `PENDING` chờ NV duyệt.<br>- `cancelLocked()`: lưu `staff_id` vào `order_refunds`.<br>- Thêm `confirmManualRefund()` để NV xác nhận hoàn tiền thủ công. |
| **Admin API & Model** | `admin/admin/controller/after-sales.php` | - Bỏ gọi `dispatchRefund()` & `checkRefund()` sang VNPay.<br>- Thêm `GET ?action=refund-export` và `POST ?action=confirm-refund`. |
| | `admin/model/hoadon.php` | - Trong `updateHoaDonById()`, bỏ gọi `dispatchRefund()` khi admin hủy đơn. |
| | `admin/model/order-list.php` | - Lấy thêm `refund_staff_id`, `refund_staff_name`, `refund_staff_phone`, `refund_note`, `refunded_at`. |
| **Admin View & JS** | `admin/admin/view/after-sales-panel.php` | - Nâng cấp `#refund-result-dialog` thành form **Xác nhận hoàn tiền**. |
| | `admin/admin/view/hoadon.php` | - Thêm nút **Xuất DS hoàn tiền (Excel)** và nạp `xlsx.full.min.js`. |
| | `admin/admin/view/layout/js/hoadon.js` | - Hiển thị 1 dòng `Đã hoàn tiền` (không lặp), hiển thị NV phụ trách/NV hoàn tiền, lý do hủy & ghi chú duyệt ngay trên bảng.<br>- Thêm `openRefundConfirm()`, `setupRefundConfirm()`, `exportRefundListExcel()`. |
| **User** | `user/user/controller/after-sales.php` | - Bỏ gọi `dispatchRefund()` khi hủy đơn. |
| | `user/model/hoadon.php` | - Lấy thêm thông tin NV hoàn tiền + `shop_phone` trong `getOrdersByCustomerId()`. |
| | `user/user/view/lichsu-muahang.php` | - Hiển thị thông tin NV (Tên + SĐT/Zalo) hoặc SĐT cửa hàng khi chờ hoàn tiền, và trạng thái `Đã hoàn tiền` kèm thời gian/ghi chú khi hoàn tất. |
| | `user/user/view/resources/js/after-sales.js` | - Cập nhật câu hướng dẫn popup hủy đơn phù hợp với quy trình VNPAY mới. |

---

## 6. Danh sách 8 file dư thừa trong `admin/` đã xóa
1. `admin/admin/view/thembanner.php` *(file rỗng 0 bytes)*
2. `admin/model/chitietphieunhap.php` *(file rỗng 0 bytes — hàm đã nằm trong `model/phieunhap.php`)*
3. `admin/admin/view/chitiethoadon.php` *(file HTML mẫu tĩnh cũ — trang thật dùng `view/xetduyetHD.php`)*
4. `admin/admin/view/xoaquyen.php` *(xóa quyền đã xử lý trong `controller/pagPhanQuyen.php`)*
5. `admin/admin/view/layout/js/after-sales.js` *(đã gộp vào `layout/js/hoadon.js`)*
6. `admin/admin/view/layout/js/payment-overview.js` *(bảng overview cũ không còn dùng)*
7. `admin/admin/controller/exportExcelThongKe.php` *(xuất Excel thống kê chạy bằng JS trong `thongke.js`)*
8. `admin/admin/controller/xoactdanhmuc.php` *(không có nơi nào gọi tới)*
