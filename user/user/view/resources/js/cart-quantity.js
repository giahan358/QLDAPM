(() => {
    const container = document.getElementById('cart-items-container');
    if (!container) return;
    const states = new Map();
    const checkout = document.querySelector('.continue-order-page');
    function busy() {
        return [...states.values()].some(s => s.timer || s.saving || s.invalid || s.desired !== s.saved);
    }
    function updateCheckout() {
        const pending = busy();
        checkout?.querySelector('button')?.toggleAttribute('disabled', pending);
        checkout?.querySelector('a')?.setAttribute('aria-disabled', String(pending));
    }
    checkout?.addEventListener('click', event => {
        if (busy()) { event.preventDefault(); event.stopImmediatePropagation(); }
    }, true);
    function state(row) {
        if (!states.has(row)) {
            const value = Number(row.querySelector('input.-quantity-input').value);
            states.set(row, { saved: value, desired: value, timer: null, saving: false, invalid: false });
        }
        return states.get(row);
    }
    function totals() {
        let total = 0;
        container.querySelectorAll('.item-cart-detail').forEach(row => {
            const value = Number(row.querySelector('input.-quantity-input').value);
            const amount = Number.isInteger(value) && value > 0 ? value * Number(row.dataset.price) : 0;
            row.querySelector('.box-total-price-cart-detail p').textContent = String(amount);
            total += amount;
        });
        document.getElementById('total-price').textContent = String(total);
    }
    async function save(row) {
        const s = state(row);
        clearTimeout(s.timer); s.timer = null;
        if (!row.isConnected || s.saving || s.invalid || s.saved === s.desired) { updateCheckout(); return; }
        const quantity = s.desired;
        s.saving = true; updateCheckout();
        try {
            const params = new URLSearchParams({ action: 'capNhat', idGioHang: row.dataset.idgiohang, idSach: row.dataset.idsach, soLuong: quantity });
            const response = await fetch('../controller/giohang.php?' + params, { credentials: 'same-origin', cache: 'no-store' });
            const result = await response.json();
            if (!response.ok || result.status !== 'success') throw new Error(result.message || 'Không thể cập nhật số lượng.');
            s.saved = quantity;
        } catch (error) {
            s.desired = s.saved;
            s.invalid = false;
            row.querySelector('input.-quantity-input').value = s.saved;
            totals();
            alert(error.message || 'Không thể lưu số lượng. Vui lòng thử lại.');
        } finally {
            s.saving = false;
            if (row.isConnected && !s.invalid && s.desired !== s.saved) save(row);
            else if (!busy() && typeof window.loadCartItems === 'function') window.loadCartItems();
            updateCheckout();
        }
    }
    function change(input, final = false) {
        const row = input.closest('.item-cart-detail');
        const s = state(row);
        let value = input.value.trim();
        if (!/^[1-9]\d*$/.test(value)) {
            if (!final) {
                s.invalid = true; clearTimeout(s.timer); s.timer = null;
                totals(); updateCheckout(); return;
            }
            value = String(s.saved);
        }
        const quantity = Math.min(Number(value), Number(row.dataset.sltonkho));
        input.value = quantity;
        s.invalid = false; s.desired = quantity;
        row.querySelector('.cart-detail__quanity-col').dataset.curQuantity = quantity;
        totals();
        clearTimeout(s.timer);
        s.timer = setTimeout(() => save(row), final ? 0 : 250);
        updateCheckout();
    }
    // Capture the original value before the first keystroke changes it.
    container.addEventListener('focusin', event => {
        if (event.target.matches('input.-quantity-input')) state(event.target.closest('.item-cart-detail'));
    });
    container.addEventListener('input', event => {
        if (event.target.matches('input.-quantity-input')) change(event.target);
    });
    container.addEventListener('change', event => {
        if (event.target.matches('input.-quantity-input')) change(event.target, true);
    });
    container.addEventListener('click', event => {
        const button = event.target.closest('.increase-btn, .decrease-btn');
        if (!button) return;
        event.preventDefault(); event.stopImmediatePropagation();
        const row = button.closest('.item-cart-detail');
        const s = state(row);
        const input = row.querySelector('input.-quantity-input');
        const current = /^[1-9]\d*$/.test(input.value) ? Number(input.value) : s.saved;
        input.value = Math.max(1, current + (button.classList.contains('increase-btn') ? 1 : -1));
        change(input, true);
    }, true);
    new MutationObserver(() => {
        for (const [row, s] of states) if (!row.isConnected) { clearTimeout(s.timer); states.delete(row); }
        updateCheckout();
    }).observe(container, { childList: true });
})();
