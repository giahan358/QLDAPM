// Related cards have their own product IDs; do not read the main product form.
(() => {
    const related = document.querySelector('.block-item-products-like[data-customer-id]');
    if (!related) return;

    const pendingProducts = new Set();
    let modalTimer;

    related.addEventListener('click', async (event) => {
        const button = event.target.closest('.cartModal, .buy-now-custom');
        if (!button || !related.contains(button)) return;
        event.preventDefault();

        const customerId = related.dataset.customerId;
        if (!/^[1-9]\d*$/.test(customerId || '')) {
            alert('Vui lòng đăng nhập để mua hoặc thêm sản phẩm vào giỏ hàng.');
            window.location.href = 'index.php?pg=dangnhap';
            return;
        }

        const productId = button.dataset.idsach;
        if (!/^[1-9]\d*$/.test(productId || '') || pendingProducts.has(productId)) return;

        const buyNow = button.classList.contains('buy-now-custom');
        if (buyNow) {
            window.UniBookBuyNow(productId, 1);
            return;
        }
        const controls = button.closest('.box-add-to-card').querySelectorAll('.cartModal, .buy-now-custom');
        pendingProducts.add(productId);
        controls.forEach((control) => {
            control.setAttribute('aria-disabled', 'true');
            if (control.tagName === 'BUTTON') control.disabled = true;
        });

        try {
            const response = await fetch('../controller/giohang.php', {
                method: 'POST',
                credentials: 'same-origin',
                body: new URLSearchParams({
                    action: 'them', idKhachHang: customerId, idSach: productId, soLuong: '1'
                })
            });
            if (!response.ok) throw new Error('Không thể thêm sản phẩm. Vui lòng thử lại.');
            const result = await response.json();
            if (!result || result.status !== 'success') {
                throw new Error(result?.message || 'Không thể thêm sản phẩm vào giỏ hàng.');
            }

            if (typeof window.loadCartItems === 'function') window.loadCartItems();
            const modal = document.getElementById('modal-them-vao-gio-hang');
            if (modal) {
                clearTimeout(modalTimer);
                modal.classList.add('block-modal-active');
                modalTimer = setTimeout(() => modal.classList.remove('block-modal-active'), 3000);
            }
        } catch (error) {
            alert(error instanceof SyntaxError ? 'Phản hồi không hợp lệ. Vui lòng kiểm tra lại giỏ hàng.' : error.message);
        } finally {
            pendingProducts.delete(productId);
            controls.forEach((control) => {
                control.removeAttribute('aria-disabled');
                if (control.tagName === 'BUTTON') control.disabled = false;
            });
        }
    });

    related.addEventListener('keydown', (event) => {
        const button = event.target.closest('.cartModal[role="button"]');
        if (button && (event.key === 'Enter' || event.key === ' ')) {
            event.preventDefault();
            button.click();
        }
    });
})();
