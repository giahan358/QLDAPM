<link rel="stylesheet" href="../view/resources/style/after-sales.css?v=2">
<div id="user-after-sales" data-csrf="<?=htmlspecialchars($_SESSION['payment_csrf'],ENT_QUOTES,'UTF-8')?>"></div>
<dialog id="cancel-order-dialog" class="ub-dialog">
    <form id="cancel-order-form">
        <h2>Hủy đơn hàng <span id="cancel-order-code"></span></h2>
        <p id="cancel-order-help"></p>
        <label for="cancel-order-reason">Lý do hủy</label>
        <textarea id="cancel-order-reason" name="reason" maxlength="500" rows="4" required></textarea>
        <p class="ub-form-message" role="status"></p>
        <div class="ub-dialog-actions"><button type="button" data-close-dialog>Quay lại</button><button type="submit">Xác nhận</button></div>
    </form>
</dialog>
<dialog id="review-order-dialog" class="ub-dialog">
    <form id="review-order-form" enctype="multipart/form-data">
        <h2>Đánh giá sản phẩm</h2>
        <p id="review-order-deadline"></p>
        <label for="review-book">Sản phẩm trong đơn</label>
        <select id="review-book" name="book_id" required></select>
        <label for="review-rating">Số sao</label>
        <select id="review-rating" name="rating" required>
            <option value="">Chọn số sao</option><option value="5">★★★★★ — Rất hài lòng</option>
            <option value="4">★★★★☆ — Hài lòng</option><option value="3">★★★☆☆ — Bình thường</option>
            <option value="2">★★☆☆☆ — Chưa hài lòng</option><option value="1">★☆☆☆☆ — Không hài lòng</option>
        </select>
        <label for="review-comment">Nhận xét về sản phẩm đã nhận</label>
        <textarea id="review-comment" name="comment" maxlength="2000" rows="5" required placeholder="Chia sẻ trải nghiệm của bạn về sản phẩm…"></textarea>
        <label for="review-images">Ảnh sản phẩm đã nhận (không bắt buộc)</label>
        <input id="review-images" name="images[]" type="file" accept="image/jpeg,image/png,image/webp" multiple>
        <p class="ub-help">Tối đa 3 ảnh JPG/PNG/WebP, mỗi ảnh 2 MB.</p>
        <div id="review-image-previews" class="ub-review-images"></div>
        <p class="ub-form-message" role="status"></p>
        <div class="ub-dialog-actions"><button type="button" data-close-dialog>Đóng</button><button type="submit">Gửi đánh giá</button></div>
    </form>
</dialog>
<script src="../view/resources/js/after-sales.js?v=1" defer></script>
<script src="../view/resources/js/payment-history.js?v=expired-4" defer></script>
