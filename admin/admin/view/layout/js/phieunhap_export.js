/**
 * Module dùng chung cho chức năng In / Xuất Phiếu Nhập (Excel & PDF).
 * Sử dụng tại phieunhap.php và chitietphieunhap.php.
 */
(function (window, document) {
    'use strict';

    let pendingExportAction = null;

    function formatDateVN(dateStr) {
        if (!dateStr) return '';
        const parts = String(dateStr).split('-');
        return parts.length === 3 ? `${parts[2]}/${parts[1]}/${parts[0]}` : dateStr;
    }

    function getCurrentDateTimeStr() {
        const now = new Date();
        const pad = (n) => ('0' + n).slice(-2);
        return `${pad(now.getDate())}/${pad(now.getMonth() + 1)}/${now.getFullYear()} ${pad(now.getHours())}:${pad(now.getMinutes())}:${pad(now.getSeconds())}`;
    }

    function escapeHtml(str) {
        if (str === null || str === undefined) return '';
        return String(str)
            .replace(/&/g, '&amp;')
            .replace(/</g, '&lt;')
            .replace(/>/g, '&gt;')
            .replace(/"/g, '&quot;')
            .replace(/'/g, '&#39;');
    }

    function ensureModalInjected() {
        if (document.getElementById('pnPrintModal')) return;

        const style = document.createElement('style');
        style.id = 'pnPrintModalStyle';
        style.textContent = `
            .pn-print-overlay {
                position: fixed;
                inset: 0;
                background: rgba(15, 23, 42, 0.55);
                display: none;
                align-items: center;
                justify-content: center;
                z-index: 99999;
                padding: 16px;
            }
            .pn-print-overlay.open {
                display: flex;
            }
            .pn-print-modal {
                background: #ffffff;
                border-radius: 12px;
                width: 100%;
                max-width: 440px;
                box-shadow: 0 20px 45px rgba(0, 0, 0, 0.22);
                overflow: hidden;
                font-family: 'Segoe UI', Roboto, Arial, sans-serif;
                animation: pnModalFadeIn 0.18s ease-out;
            }
            @keyframes pnModalFadeIn {
                from { opacity: 0; transform: translateY(-10px) scale(0.98); }
                to { opacity: 1; transform: translateY(0) scale(1); }
            }
            .pn-print-header {
                display: flex;
                align-items: center;
                justify-content: space-between;
                padding: 16px 20px;
                border-bottom: 1px solid #e5e7eb;
                background: #f8fafc;
            }
            .pn-print-header h3 {
                margin: 0;
                font-size: 17px;
                font-weight: 700;
                color: #1e293b;
                display: flex;
                align-items: center;
                gap: 8px;
            }
            .pn-print-close {
                background: transparent;
                border: none;
                font-size: 20px;
                line-height: 1;
                color: #64748b;
                cursor: pointer;
                padding: 4px 8px;
                border-radius: 6px;
                width: auto !important;
                min-width: 0 !important;
            }
            .pn-print-close:hover {
                background: #e2e8f0;
                color: #0f172a;
            }
            .pn-print-body {
                padding: 20px;
            }
            .pn-print-desc {
                margin: 0 0 16px 0;
                font-size: 14px;
                color: #475569;
            }
            .pn-print-options {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 14px;
            }
            .pn-print-option {
                display: flex;
                flex-direction: column;
                align-items: center;
                justify-content: center;
                gap: 8px;
                padding: 20px 14px;
                border: 2px solid #e2e8f0;
                border-radius: 10px;
                background: #ffffff;
                cursor: pointer;
                transition: all 0.18s ease;
                text-align: center;
                width: 100% !important;
            }
            .pn-print-option:hover:not(:disabled) {
                transform: translateY(-2px);
                box-shadow: 0 8px 18px rgba(0, 0, 0, 0.08);
            }
            .pn-print-option.excel:hover:not(:disabled) {
                border-color: #218838;
                background: #f0fdf4;
            }
            .pn-print-option.pdf:hover:not(:disabled) {
                border-color: #dc2626;
                background: #fef2f2;
            }
            .pn-print-option:disabled {
                opacity: 0.6;
                cursor: wait;
            }
            .pn-print-option i {
                font-size: 34px;
            }
            .pn-print-option.excel i { color: #16a34a; }
            .pn-print-option.pdf i { color: #dc2626; }
            .pn-print-option .opt-title {
                font-size: 15px;
                font-weight: 700;
                color: #1e293b;
            }
            .pn-print-option .opt-sub {
                font-size: 12px;
                color: #64748b;
            }
            .pn-print-status {
                margin-top: 14px;
                text-align: center;
                font-size: 13px;
                color: #0284c7;
                font-weight: 600;
                min-height: 18px;
            }
        `;
        document.head.appendChild(style);

        const overlay = document.createElement('div');
        overlay.id = 'pnPrintModal';
        overlay.className = 'pn-print-overlay';
        overlay.innerHTML = `
            <div class="pn-print-modal" role="dialog" aria-modal="true" aria-labelledby="pnPrintModalTitle">
                <div class="pn-print-header">
                    <h3 id="pnPrintModalTitle"><i class="fas fa-print"></i> In phiếu nhập</h3>
                    <button type="button" class="pn-print-close" id="pnPrintCloseBtn" title="Đóng">&times;</button>
                </div>
                <div class="pn-print-body">
                    <p class="pn-print-desc" id="pnPrintModalDesc">Chọn định dạng tệp muốn in và tải về thư mục Download:</p>
                    <div class="pn-print-options">
                        <button type="button" class="pn-print-option excel" id="pnChooseExcel">
                            <i class="fas fa-file-excel"></i>
                            <span class="opt-title">Xuất Excel</span>
                            <span class="opt-sub">Tải file .xlsx</span>
                        </button>
                        <button type="button" class="pn-print-option pdf" id="pnChoosePdf">
                            <i class="fas fa-file-pdf"></i>
                            <span class="opt-title">Xuất PDF</span>
                            <span class="opt-sub">Tải file .pdf</span>
                        </button>
                    </div>
                    <div class="pn-print-status" id="pnPrintStatus"></div>
                </div>
            </div>
        `;
        document.body.appendChild(overlay);

        const closeBtn = document.getElementById('pnPrintCloseBtn');
        closeBtn.addEventListener('click', closePrintModal);
        overlay.addEventListener('click', function (e) {
            if (e.target === overlay) closePrintModal();
        });
        document.addEventListener('keydown', function (e) {
            if (e.key === 'Escape' && overlay.classList.contains('open')) {
                closePrintModal();
            }
        });

        document.getElementById('pnChooseExcel').addEventListener('click', () => handleChoice('excel'));
        document.getElementById('pnChoosePdf').addEventListener('click', () => handleChoice('pdf'));
    }

    function openPrintModal(titleText, descText, exportHandler) {
        ensureModalInjected();
        pendingExportAction = exportHandler;
        document.getElementById('pnPrintModalTitle').innerHTML = `<i class="fas fa-print"></i> ${escapeHtml(titleText)}`;
        document.getElementById('pnPrintModalDesc').textContent = descText;
        document.getElementById('pnPrintStatus').textContent = '';
        setModalBusy(false);
        document.getElementById('pnPrintModal').classList.add('open');
    }

    function closePrintModal() {
        const modal = document.getElementById('pnPrintModal');
        if (modal) modal.classList.remove('open');
        pendingExportAction = null;
    }

    function setModalBusy(isBusy, statusText = '') {
        const btnExcel = document.getElementById('pnChooseExcel');
        const btnPdf = document.getElementById('pnChoosePdf');
        const statusEl = document.getElementById('pnPrintStatus');
        if (btnExcel) btnExcel.disabled = isBusy;
        if (btnPdf) btnPdf.disabled = isBusy;
        if (statusEl) statusEl.textContent = statusText;
    }

    async function handleChoice(format) {
        if (!pendingExportAction) return;
        setModalBusy(true, format === 'pdf' ? 'Đang tạo file PDF và tải xuống...' : 'Đang tạo file Excel và tải xuống...');
        try {
            await pendingExportAction(format);
            closePrintModal();
        } catch (err) {
            setModalBusy(false, '');
            alert(err && err.message ? err.message : 'Có lỗi xảy ra khi xuất file!');
        }
    }

    // ==================== XUẤT CHI TIẾT 1 PHIẾU NHẬP ====================
    function exportSingleToExcel(receipt, items) {
        if (typeof XLSX === 'undefined') {
            throw new Error('Thư viện xuất Excel chưa sẵn sàng. Vui lòng tải lại trang!');
        }
        if (!receipt) {
            throw new Error('Không tìm thấy thông tin phiếu nhập để xuất Excel!');
        }

        const nccName = receipt.tenncc ? `${receipt.tenncc} (ID: ${receipt.idnhacungcap})` : `NCC #${receipt.idnhacungcap}`;
        const nvName = receipt.tennhanvien ? `${receipt.tennhanvien} (ID: ${receipt.idnhanvien})` : `NV #${receipt.idnhanvien}`;
        const isAct = Number(receipt.trangthai) === 1;

        const wsData = [
            ['PHIẾU NHẬP HÀNG CHI TIẾT'],
            [`Mã Phiếu Nhập: PN${String(receipt.idphieunhap).padStart(4, '0')} | Ngày nhập: ${formatDateVN(receipt.ngaynhap)}`],
            [`Nhà cung cấp: ${nccName}`],
            [`Nhân viên lập phiếu: ${nvName}`],
            [`Trạng thái phiếu: ${isAct ? 'Hoạt động' : 'Đã hủy'}`],
            [`Thời gian xuất file: ${getCurrentDateTimeStr()}`],
            [],
            ['STT', 'Mã Sách', 'Tên Sách', 'Số Lượng', 'Đơn Giá Nhập (VNĐ)', 'Lợi Nhuận (%)', 'Thành Tiền (VNĐ)']
        ];

        let totalQty = 0;
        let totalMoney = 0;

        (items || []).forEach((item, index) => {
            const qty = Number(item.soluong) || 0;
            const price = Number(item.gia) || 0;
            const profit = Number(item.loinhuan) || 0;
            const itemTotal = qty * price;
            totalQty += qty;
            totalMoney += itemTotal;

            wsData.push([
                index + 1,
                'S' + String(item.idsach).padStart(4, '0'),
                item.tensach || `Sách #${item.idsach}`,
                qty,
                price,
                profit + '%',
                itemTotal
            ]);
        });

        const summaryRowIndex = wsData.length;
        wsData.push(['TỔNG CỘNG', '', '', totalQty, '', '', totalMoney]);

        const ws = XLSX.utils.aoa_to_sheet(wsData);
        ws['!cols'] = [
            { wch: 8 },
            { wch: 14 },
            { wch: 34 },
            { wch: 14 },
            { wch: 22 },
            { wch: 16 },
            { wch: 24 }
        ];
        ws['!merges'] = [
            { s: { r: 0, c: 0 }, e: { r: 0, c: 6 } },
            { s: { r: 1, c: 0 }, e: { r: 1, c: 6 } },
            { s: { r: 2, c: 0 }, e: { r: 2, c: 6 } },
            { s: { r: 3, c: 0 }, e: { r: 3, c: 6 } },
            { s: { r: 4, c: 0 }, e: { r: 4, c: 6 } },
            { s: { r: 5, c: 0 }, e: { r: 5, c: 6 } },
            { s: { r: summaryRowIndex, c: 0 }, e: { r: summaryRowIndex, c: 2 } }
        ];

        for (let r = 7; r <= summaryRowIndex; r++) {
            [3, 4, 6].forEach((c) => {
                const ref = XLSX.utils.encode_cell({ r, c });
                if (ws[ref] && typeof ws[ref].v === 'number') {
                    ws[ref].z = '#,##0';
                }
            });
        }

        const wb = XLSX.utils.book_new();
        XLSX.utils.book_append_sheet(wb, ws, `PhieuNhap_${receipt.idphieunhap}`);
        const fileName = `Phieu_Nhap_Hang_PN${String(receipt.idphieunhap).padStart(4, '0')}.xlsx`;
        XLSX.writeFile(wb, fileName);
    }

    async function renderHtmlToPdfAndDownload(htmlContent, fileName, orientation = 'portrait') {
        if (typeof html2pdf === 'undefined') {
            throw new Error('Thư viện xuất PDF chưa sẵn sàng. Vui lòng tải lại trang!');
        }

        const opt = {
            margin: [8, 8, 8, 8],
            filename: fileName,
            image: { type: 'jpeg', quality: 0.98 },
            html2canvas: {
                scale: 2,
                useCORS: true,
                logging: false,
                backgroundColor: '#ffffff'
            },
            jsPDF: { unit: 'mm', format: 'a4', orientation: orientation }
        };

        await html2pdf().set(opt).from(htmlContent, 'string').save();
    }

    async function exportSingleToPDF(receipt, items) {
        if (!receipt) {
            throw new Error('Không tìm thấy thông tin phiếu nhập để xuất PDF!');
        }

        const maPN = 'PN' + String(receipt.idphieunhap).padStart(4, '0');
        const nccName = receipt.tenncc ? `${receipt.tenncc} (ID: ${receipt.idnhacungcap})` : `NCC #${receipt.idnhacungcap}`;
        const nvName = receipt.tennhanvien ? `${receipt.tennhanvien} (ID: ${receipt.idnhanvien})` : `NV #${receipt.idnhanvien}`;
        const isAct = Number(receipt.trangthai) === 1;

        let totalQty = 0;
        let totalMoney = 0;
        const rowsHtml = (items || []).map((item, index) => {
            const qty = Number(item.soluong) || 0;
            const price = Number(item.gia) || 0;
            const profit = Number(item.loinhuan) || 0;
            const itemTotal = qty * price;
            totalQty += qty;
            totalMoney += itemTotal;

            return `
                <tr>
                    <td style="text-align:center;">${index + 1}</td>
                    <td style="text-align:center; font-weight:600;">S${String(item.idsach).padStart(4, '0')}</td>
                    <td style="text-align:left;">${escapeHtml(item.tensach || ('Sách #' + item.idsach))}</td>
                    <td style="text-align:right;">${qty.toLocaleString('vi-VN')}</td>
                    <td style="text-align:right;">${price.toLocaleString('vi-VN')}đ</td>
                    <td style="text-align:center;">${profit}%</td>
                    <td style="text-align:right; font-weight:600;">${itemTotal.toLocaleString('vi-VN')}đ</td>
                </tr>
            `;
        }).join('');

        const emptyRow = `<tr><td colspan="7" style="text-align:center; color:#64748b; padding:16px;">Chưa có chi tiết sản phẩm.</td></tr>`;

        const html = `
            <div style="font-family: 'Segoe UI', Roboto, Arial, sans-serif; color: #1e293b; padding: 18px 22px; font-size: 13px; line-height: 1.5;">
                <div style="text-align: center; border-bottom: 2px solid #0f172a; padding-bottom: 12px; margin-bottom: 16px;">
                    <div style="font-size: 12px; text-transform: uppercase; letter-spacing: 1px; color: #475569;">Hệ thống quản lý nhà sách UniBook</div>
                    <h1 style="margin: 4px 0 2px; font-size: 22px; color: #0f172a; letter-spacing: 0.5px;">PHIẾU NHẬP HÀNG</h1>
                    <div style="font-size: 13px; color: #334155;">Mã phiếu: <strong>${escapeHtml(maPN)}</strong> &nbsp;|&nbsp; Ngày nhập: <strong>${escapeHtml(formatDateVN(receipt.ngaynhap))}</strong></div>
                </div>

                <table style="width: 100%; border-collapse: collapse; margin-bottom: 16px; font-size: 13px;">
                    <tr>
                        <td style="padding: 4px 0; width: 55%;"><strong>Nhà cung cấp:</strong> ${escapeHtml(nccName)}</td>
                        <td style="padding: 4px 0;"><strong>Trạng thái:</strong> <span style="color:${isAct ? '#16a34a' : '#dc2626'}; font-weight:600;">${isAct ? 'Hoạt động' : 'Đã hủy'}</span></td>
                    </tr>
                    <tr>
                        <td style="padding: 4px 0;"><strong>Nhân viên lập:</strong> ${escapeHtml(nvName)}</td>
                        <td style="padding: 4px 0;"><strong>Thời gian in:</strong> ${escapeHtml(getCurrentDateTimeStr())}</td>
                    </tr>
                </table>

                <table style="width: 100%; border-collapse: collapse; margin-bottom: 16px; font-size: 12.5px;">
                    <thead>
                        <tr style="background: #f1f5f9; color: #0f172a;">
                            <th style="border: 1px solid #cbd5e1; padding: 8px 6px; width: 40px;">STT</th>
                            <th style="border: 1px solid #cbd5e1; padding: 8px 6px; width: 78px;">Mã Sách</th>
                            <th style="border: 1px solid #cbd5e1; padding: 8px 8px; text-align: left;">Tên Sách</th>
                            <th style="border: 1px solid #cbd5e1; padding: 8px 6px; width: 65px; text-align: right;">SL</th>
                            <th style="border: 1px solid #cbd5e1; padding: 8px 8px; width: 105px; text-align: right;">Đơn Giá Nhập</th>
                            <th style="border: 1px solid #cbd5e1; padding: 8px 6px; width: 75px;">Lợi Nhuận</th>
                            <th style="border: 1px solid #cbd5e1; padding: 8px 8px; width: 115px; text-align: right;">Thành Tiền</th>
                        </tr>
                    </thead>
                    <tbody>
                        ${rowsHtml || emptyRow}
                    </tbody>
                    <tfoot>
                        <tr style="background: #f8fafc; font-weight: 700;">
                            <td colspan="3" style="border: 1px solid #cbd5e1; padding: 8px; text-align: right;">TỔNG CỘNG</td>
                            <td style="border: 1px solid #cbd5e1; padding: 8px 6px; text-align: right;">${totalQty.toLocaleString('vi-VN')}</td>
                            <td colspan="2" style="border: 1px solid #cbd5e1; padding: 8px;"></td>
                            <td style="border: 1px solid #cbd5e1; padding: 8px; text-align: right; color: #dc2626;">${totalMoney.toLocaleString('vi-VN')}đ</td>
                        </tr>
                    </tfoot>
                </table>

                <style>
                    .pn-pdf-table td { border: 1px solid #cbd5e1; padding: 7px 6px; }
                </style>

                <div style="display: flex; justify-content: space-between; margin-top: 28px; padding: 0 24px; text-align: center;">
                    <div>
                        <div style="font-weight: 700;">Người lập phiếu</div>
                        <div style="font-size: 11.5px; color: #64748b; font-style: italic;">(Ký, ghi rõ họ tên)</div>
                    </div>
                    <div>
                        <div style="font-weight: 700;">Nhà cung cấp</div>
                        <div style="font-size: 11.5px; color: #64748b; font-style: italic;">(Ký, ghi rõ họ tên)</div>
                    </div>
                    <div>
                        <div style="font-weight: 700;">Thủ kho</div>
                        <div style="font-size: 11.5px; color: #64748b; font-style: italic;">(Ký, ghi rõ họ tên)</div>
                    </div>
                </div>
            </div>
        `.replace('<tbody>', '<tbody class="pn-pdf-table">');

        const fileName = `Phieu_Nhap_Hang_${maPN}.pdf`;
        await renderHtmlToPdfAndDownload(html, fileName, 'portrait');
    }

    // ==================== XUẤT DANH SÁCH PHIẾU NHẬP ====================
    function exportListToExcel(list, filters) {
        if (typeof XLSX === 'undefined') {
            throw new Error('Thư viện xuất Excel chưa sẵn sàng. Vui lòng tải lại trang!');
        }

        const { startDate, endDate, keyword } = filters || {};
        let filterText = 'Tất cả';
        if (startDate || endDate) {
            filterText = `Từ ngày ${formatDateVN(startDate) || '...'} đến ngày ${formatDateVN(endDate) || '...'}`;
        }
        if (keyword) {
            filterText += ` | Từ khóa tìm kiếm: "${keyword}"`;
        }

        const wsData = [
            ['BÁO CÁO DANH SÁCH PHIẾU NHẬP HÀNG'],
            [`Điều kiện lọc: ${filterText}`],
            [`Ngày xuất báo cáo: ${getCurrentDateTimeStr()}`],
            [],
            ['STT', 'Mã Phiếu Nhập', 'Nhà Cung Cấp', 'Nhân Viên Lập', 'Ngày Nhập', 'Trạng Thái', 'Tổng Tiền (VNĐ)']
        ];

        let totalAmount = 0;
        list.forEach((item, index) => {
            const ncc = item.tenncc ? `${item.tenncc} (ID: ${item.idnhacungcap})` : `NCC #${item.idnhacungcap}`;
            const nv = item.tennhanvien ? `${item.tennhanvien} (ID: ${item.idnhanvien})` : `NV #${item.idnhanvien}`;
            const statusStr = Number(item.trangthai) === 1 ? 'Hoạt động' : 'Đã hủy';
            const amount = Number(item.tongtien) || 0;
            totalAmount += amount;

            wsData.push([
                index + 1,
                'PN' + String(item.idphieunhap).padStart(4, '0'),
                ncc,
                nv,
                formatDateVN(item.ngaynhap),
                statusStr,
                amount
            ]);
        });

        const summaryRowIndex = wsData.length;
        wsData.push(['TỔNG CỘNG', '', '', '', '', `${list.length} phiếu`, totalAmount]);

        const ws = XLSX.utils.aoa_to_sheet(wsData);
        ws['!cols'] = [
            { wch: 8 },
            { wch: 18 },
            { wch: 30 },
            { wch: 25 },
            { wch: 15 },
            { wch: 15 },
            { wch: 22 }
        ];
        ws['!merges'] = [
            { s: { r: 0, c: 0 }, e: { r: 0, c: 6 } },
            { s: { r: 1, c: 0 }, e: { r: 1, c: 6 } },
            { s: { r: 2, c: 0 }, e: { r: 2, c: 6 } },
            { s: { r: summaryRowIndex, c: 0 }, e: { r: summaryRowIndex, c: 4 } }
        ];

        for (let r = 4; r <= summaryRowIndex; r++) {
            const revRef = XLSX.utils.encode_cell({ r, c: 6 });
            if (ws[revRef] && typeof ws[revRef].v === 'number') {
                ws[revRef].z = '#,##0';
            }
        }

        const wb = XLSX.utils.book_new();
        XLSX.utils.book_append_sheet(wb, ws, 'DanhSachPhieuNhap');

        const cleanStart = startDate ? startDate.replace(/-/g, '') : 'all';
        const cleanEnd = endDate ? endDate.replace(/-/g, '') : 'all';
        XLSX.writeFile(wb, `Danh_Sach_Phieu_Nhap_${cleanStart}_den_${cleanEnd}.xlsx`);
    }

    async function exportListToPDF(list, filters) {
        const { startDate, endDate, keyword } = filters || {};
        let filterText = 'Tất cả';
        if (startDate || endDate) {
            filterText = `Từ ngày ${formatDateVN(startDate) || '...'} đến ngày ${formatDateVN(endDate) || '...'}`;
        }
        if (keyword) {
            filterText += ` | Từ khóa: "${keyword}"`;
        }

        let totalAmount = 0;
        const rowsHtml = list.map((item, index) => {
            const ncc = item.tenncc ? `${item.tenncc} (ID: ${item.idnhacungcap})` : `NCC #${item.idnhacungcap}`;
            const nv = item.tennhanvien ? `${item.tennhanvien} (ID: ${item.idnhanvien})` : `NV #${item.idnhanvien}`;
            const isAct = Number(item.trangthai) === 1;
            const amount = Number(item.tongtien) || 0;
            totalAmount += amount;

            return `
                <tr>
                    <td style="border:1px solid #cbd5e1; padding:7px 6px; text-align:center;">${index + 1}</td>
                    <td style="border:1px solid #cbd5e1; padding:7px 6px; text-align:center; font-weight:600;">PN${String(item.idphieunhap).padStart(4, '0')}</td>
                    <td style="border:1px solid #cbd5e1; padding:7px 8px;">${escapeHtml(ncc)}</td>
                    <td style="border:1px solid #cbd5e1; padding:7px 8px;">${escapeHtml(nv)}</td>
                    <td style="border:1px solid #cbd5e1; padding:7px 6px; text-align:center;">${escapeHtml(formatDateVN(item.ngaynhap))}</td>
                    <td style="border:1px solid #cbd5e1; padding:7px 6px; text-align:center; color:${isAct ? '#16a34a' : '#dc2626'}; font-weight:600;">${isAct ? 'Hoạt động' : 'Đã hủy'}</td>
                    <td style="border:1px solid #cbd5e1; padding:7px 8px; text-align:right; font-weight:600;">${amount.toLocaleString('vi-VN')}đ</td>
                </tr>
            `;
        }).join('');

        const html = `
            <div style="font-family: 'Segoe UI', Roboto, Arial, sans-serif; color: #1e293b; padding: 18px 22px; font-size: 13px;">
                <div style="text-align: center; border-bottom: 2px solid #0f172a; padding-bottom: 10px; margin-bottom: 14px;">
                    <h1 style="margin: 0 0 4px; font-size: 20px;">BÁO CÁO DANH SÁCH PHIẾU NHẬP HÀNG</h1>
                    <div style="font-size: 12.5px; color: #475569;">Điều kiện lọc: ${escapeHtml(filterText)} &nbsp;|&nbsp; Ngày xuất: ${escapeHtml(getCurrentDateTimeStr())}</div>
                </div>
                <table style="width: 100%; border-collapse: collapse; font-size: 12.5px;">
                    <thead>
                        <tr style="background: #f1f5f9;">
                            <th style="border:1px solid #cbd5e1; padding:8px 6px;">STT</th>
                            <th style="border:1px solid #cbd5e1; padding:8px 6px;">Mã PN</th>
                            <th style="border:1px solid #cbd5e1; padding:8px 8px; text-align:left;">Nhà Cung Cấp</th>
                            <th style="border:1px solid #cbd5e1; padding:8px 8px; text-align:left;">Nhân Viên</th>
                            <th style="border:1px solid #cbd5e1; padding:8px 6px;">Ngày Nhập</th>
                            <th style="border:1px solid #cbd5e1; padding:8px 6px;">Trạng Thái</th>
                            <th style="border:1px solid #cbd5e1; padding:8px 8px; text-align:right;">Tổng Tiền</th>
                        </tr>
                    </thead>
                    <tbody>${rowsHtml}</tbody>
                    <tfoot>
                        <tr style="background:#f8fafc; font-weight:700;">
                            <td colspan="5" style="border:1px solid #cbd5e1; padding:8px; text-align:right;">TỔNG CỘNG</td>
                            <td style="border:1px solid #cbd5e1; padding:8px; text-align:center;">${list.length} phiếu</td>
                            <td style="border:1px solid #cbd5e1; padding:8px; text-align:right; color:#dc2626;">${totalAmount.toLocaleString('vi-VN')}đ</td>
                        </tr>
                    </tfoot>
                </table>
            </div>
        `;

        const cleanStart = startDate ? startDate.replace(/-/g, '') : 'all';
        const cleanEnd = endDate ? endDate.replace(/-/g, '') : 'all';
        await renderHtmlToPdfAndDownload(html, `Danh_Sach_Phieu_Nhap_${cleanStart}_den_${cleanEnd}.pdf`, 'landscape');
    }

    // ==================== API PUBLIC ====================
    async function openPrintSinglePhieuNhap(idphieunhap) {
        try {
            const response = await fetch(`../controller/pagPhieuNhap.php?idphieunhap=${idphieunhap}`);
            const res = await response.json();
            if (res.status !== 'success' || !res.receipt) {
                alert('Không tìm thấy thông tin phiếu nhập #' + idphieunhap);
                return;
            }
            openPrintSinglePhieuNhapWithData(res.receipt, res.items || []);
        } catch (err) {
            alert('Lỗi khi tải thông tin phiếu nhập: ' + err.message);
        }
    }

    function openPrintSinglePhieuNhapWithData(receipt, items) {
        if (!receipt) {
            alert('Không tìm thấy thông tin phiếu nhập!');
            return;
        }
        const maPN = 'PN' + String(receipt.idphieunhap).padStart(4, '0');
        openPrintModal(
            `In phiếu nhập ${maPN}`,
            `Chọn định dạng để in và lưu phiếu nhập ${maPN} vào thư mục Download:`,
            async (format) => {
                if (format === 'excel') {
                    exportSingleToExcel(receipt, items);
                } else {
                    await exportSingleToPDF(receipt, items);
                }
            }
        );
    }

    async function openPrintListPhieuNhap() {
        const startDate = document.getElementById('start') ? document.getElementById('start').value : '';
        const endDate = document.getElementById('end') ? document.getElementById('end').value : '';
        const keyword = document.getElementById('searchPN') ? document.getElementById('searchPN').value.trim() : '';

        if (startDate && endDate && new Date(startDate) > new Date(endDate)) {
            alert('Ngày bắt đầu không được lớn hơn ngày kết thúc!');
            return;
        }

        try {
            let url = `../controller/pagPhieuNhap.php?all=1`;
            if (startDate) url += `&start=${startDate}`;
            if (endDate) url += `&end=${endDate}`;
            if (keyword) url += `&search=${encodeURIComponent(keyword)}`;

            const response = await fetch(url);
            const res = await response.json();
            const list = res.data || [];

            if (!list.length) {
                alert('Không có phiếu nhập nào phù hợp để in!');
                return;
            }

            openPrintModal(
                'In danh sách phiếu nhập',
                `Tìm thấy ${list.length} phiếu nhập. Chọn định dạng để in và lưu vào thư mục Download:`,
                async (format) => {
                    if (format === 'excel') {
                        exportListToExcel(list, { startDate, endDate, keyword });
                    } else {
                        await exportListToPDF(list, { startDate, endDate, keyword });
                    }
                }
            );
        } catch (err) {
            alert(err.message || 'Lỗi khi tải danh sách phiếu nhập!');
        }
    }

    window.PhieuNhapExport = {
        formatDateVN,
        openPrintSinglePhieuNhap,
        openPrintSinglePhieuNhapWithData,
        openPrintListPhieuNhap
    };
})(window, document);
