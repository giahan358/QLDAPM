// All product cards and the detail form share the same direct-checkout navigation.
window.UniBookBuyNow = function(book, quantity = 1) {
    if (!/^[1-9]\d*$/.test(String(book)) || !/^[1-9]\d*$/.test(String(quantity))) {
        alert('Vui lòng chọn số lượng mua hợp lệ.');
        return;
    }
    window.location.href = 'index.php?' + new URLSearchParams({pg: 'thanhtoan', buy_now: book, quantity});
};
