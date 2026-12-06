function formatDateVN(dateStr) {
    if (!dateStr) return '';
    const parts = dateStr.split('-');
    return parts.length === 3 ? `${parts[2]}/${parts[1]}/${parts[0]}` : dateStr;
}

function renderReceiptRows(receipts, tbody) {
    tbody.replaceChildren();

    if (!receipts || receipts.length === 0) {
        tbody.innerHTML = `
            <tr>
                <td colspan="9" style="text-align: center; padding: 20px; color: #888;">
                    Không tìm thấy phiếu nhập nào!
                </td>
            </tr>
        `;
        return;
    }

    receipts.forEach(receipt => {
        const nccName = receipt.tenncc ? `${receipt.tenncc} (ID: ${receipt.idnhacungcap})` : receipt.idnhacungcap;
        const nvName = receipt.tennhanvien ? `${receipt.tennhanvien} (ID: ${receipt.idnhanvien})` : receipt.idnhanvien;
        const isAct = Number(receipt.trangthai) === 1;

        const row = `
            <tr>
                <td>${receipt.idphieunhap}</td>
                <td>${nccName}</td>
                <td>${nvName}</td>
                <td>${formatDateVN(receipt.ngaynhap)}</td>
                <td><strong>${Number(receipt.tongtien || 0).toLocaleString('vi-VN')}đ</strong></td>
                <td>
                    <span style="color: ${isAct ? '#28a745' : '#dc3545'}; font-weight: 600;">
                        ${isAct ? 'Hoạt động' : 'Đã hủy'}
                    </span>
                </td>
                <td>
                    <a href="../controller/index.php?pg=chitietphieunhap&idphieunhap=${receipt.idphieunhap}" title="Xem chi tiết">
                        <img src="../view/layout/logo-icon/detail-icon.png" alt="Xem chi tiết" style="width:20px; height:20px;">
                    </a>
                </td>
                <td>
                    <a href="javascript:void(0)" onclick="PhieuNhapExport.openPrintSinglePhieuNhap(${receipt.idphieunhap})" title="In phiếu nhập #${receipt.idphieunhap} (Excel / PDF)">
                        <i class="fas fa-print icon-export-single"></i>
                    </a>
                </td>
                <td>
                    ${isAct ? `
                    <a href="../controller/index.php?pg=xoaphieunhap&idphieunhap=${receipt.idphieunhap}" onclick="return confirm('Bạn có chắc muốn xóa phiếu nhập #${receipt.idphieunhap} ?')" title="Xóa phiếu nhập">
                        <img src="../view/layout/logo-icon/delete-icon.png" alt="Xóa" style="width:20px; height:20px;">
                    </a>
                    ` : '<span style="color:#aaa;">-</span>'}
                </td>
            </tr>
        `;
        tbody.innerHTML += row;
    });
}

function updatePagination(totalPages, currentPage, onPageClick) {
    const pagination = document.getElementById('pagination');
    if (!pagination) return;
    pagination.replaceChildren();

    if (totalPages <= 1) return;

    for (let i = 1; i <= totalPages; i++) {
        pagination.innerHTML += `
            <button data-page="${i}" ${i === Number(currentPage) ? 'class="active"' : ''}>${i}</button>
        `;
    }

    pagination.querySelectorAll('button').forEach(button => {
        button.addEventListener('click', function () {
            const page = parseInt(this.getAttribute('data-page'));
            onPageClick(page);
        });
    });
}

function loadPage(page = 1) {
    fetch(`../controller/pagPhieuNhap.php?page=${page}`)
        .then(response => {
            if (!response.ok) throw new Error('Không thể tải dữ liệu phiếu nhập');
            return response.json();
        })
        .then(data => {
            const tbody = document.getElementById('receipt-table-body');
            renderReceiptRows(data.data, tbody);
            updatePagination(data.totalPages, data.currentPage, loadPage);
        })
        .catch(error => console.error('Error fetching data:', error));
}

function searchPhieuNhap(keyword, page = 1) {
    fetch(`../controller/pagPhieuNhap.php?search=${encodeURIComponent(keyword)}&page=${page}`)
        .then(response => {
            if (!response.ok) throw new Error('Không thể tìm kiếm phiếu nhập');
            return response.json();
        })
        .then(data => {
            const tbody = document.getElementById('receipt-table-body');
            renderReceiptRows(data.data, tbody);
            updatePagination(data.totalPages, data.currentPage, (newPage) => searchPhieuNhap(keyword, newPage));
        })
        .catch(error => console.error('Error fetching search data:', error));
}

function applyFiltersPN() {
    const startDate = document.getElementById('start').value;
    const endDate = document.getElementById('end').value;

    if (!startDate && !endDate) {
        loadPage(1);
        return;
    }

    if (startDate && endDate) {
        if (new Date(startDate) > new Date(endDate)) {
            alert('Ngày bắt đầu không được lớn hơn ngày kết thúc!');
            return;
        }
    }

    loadReceiptData(startDate, endDate, 1);
}

function loadReceiptData(startDate, endDate, page = 1) {
    fetch(`../controller/pagPhieuNhap.php?page=${page}&start=${startDate}&end=${endDate}`)
        .then(response => {
            if (!response.ok) throw new Error('Không thể lọc phiếu nhập');
            return response.json();
        })
        .then(data => {
            const tbody = document.getElementById('receipt-table-body');
            renderReceiptRows(data.data, tbody);
            updatePagination(data.totalPages, data.currentPage, (newPage) => loadReceiptData(startDate, endDate, newPage));
        })
        .catch(error => console.error('Error fetching filter data:', error));
}

// Chức năng In / Xuất Excel & PDF nằm tại phieunhap_export.js (window.PhieuNhapExport)

// Khởi chạy khi DOM sẵn sàng
document.addEventListener('DOMContentLoaded', function () {
    loadPage(1);

    const searchInput = document.getElementById('searchPN');
    if (searchInput) {
        let debounceTimer = null;
        searchInput.addEventListener('input', function () {
            clearTimeout(debounceTimer);
            const keyword = this.value.trim();
            debounceTimer = setTimeout(() => {
                if (keyword !== '') {
                    searchPhieuNhap(keyword);
                } else {
                    loadPage(1);
                }
            }, 300);
        });
    }
});
