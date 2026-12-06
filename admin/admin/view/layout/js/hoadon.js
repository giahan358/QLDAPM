'use strict';
let invoiceParams=new URLSearchParams(),invoicePage=1,invoiceGeneration=0;
const invoiceStatus=['Chờ xác nhận','Đang giao','Đã nhận hàng','Đã hủy'];
const paymentStatus={PENDING:'Chưa thanh toán',PAID:'Đã thanh toán',FAILED:'Thất bại',REFUNDED:'Đã hoàn tiền',REVIEW:'Cần đối soát'};
const refundStatus={QUEUED:'Chờ hoàn tiền (thủ công)',SENDING:'Chờ hoàn tiền',PROCESSING:'Chờ hoàn tiền',SUCCEEDED:'Đã hoàn tiền',REJECTED:'Hoàn tiền bị từ chối',UNKNOWN:'Chờ hoàn tiền',REVIEW:'Chờ hoàn tiền'};
async function loadPage(page){
    invoicePage=page;const generation=++invoiceGeneration;
    const params=new URLSearchParams(invoiceParams);params.set('page',page);
    const message=document.getElementById('after-sales-message');
    try{
        const response=await fetch('../controller/pagHoaDon.php?'+params,{cache:'no-store'});
        if(!response.ok)throw Error('Không tải được đơn hàng.');
        const data=await response.json();if(generation!==invoiceGeneration)return;
        if(data.status==='error')throw Error(data.message);
        invoicePage=Number(data.currentPage);
        const tbody=document.getElementById('invoice-table-body');tbody.replaceChildren();
        for(const invoice of data.data){
            const draft=invoice.row_type==='checkout';
            const row=document.createElement('tr');row.id=draft?'checkout-'+Number(invoice.checkout_id):'invoice-'+Number(invoice.idhoadon);
            const cell=text=>{const td=document.createElement('td');td.textContent=text ?? '';row.append(td);return td;};
            cell(draft?'TT-'+invoice.checkout_id:invoice.idhoadon);cell(invoice.idkhachhang);cell(invoice.thanhpho);cell(invoice.idnhanvien);
            const payment=cell(invoice.phuongthuctt);
            const note=(target,text)=>{if(!text)return;const p=document.createElement('div');p.textContent=text;target.append(p);};
            const cancelledCod=Number(invoice.trangthai)===3 && ['cod','Thanh toán khi nhận hàng'].includes(invoice.phuongthuctt) && invoice.trangthai_thanhtoan==='PENDING';
            if(invoice.refund_status){
                note(payment,refundStatus[invoice.refund_status]);
                if(invoice.refund_status==='SUCCEEDED'){
                    const who=invoice.refund_staff_name?`${invoice.refund_staff_name} (#${invoice.refund_staff_id})`:(invoice.refund_staff_id?'NV #'+invoice.refund_staff_id:'');
                    note(payment,`NV hoàn: ${who}${invoice.refunded_at?' · '+invoice.refunded_at:''}`);
                    if(invoice.refund_note)note(payment,`Ghi chú hoàn: ${invoice.refund_note}`);
                }else if(invoice.refund_staff_name){
                    note(payment,`NV phụ trách: ${invoice.refund_staff_name} (${invoice.refund_staff_phone || 'chưa có SĐT'})`);
                }
            }else{
                note(payment,cancelledCod?'Đã hủy — không thu tiền':paymentStatus[invoice.trangthai_thanhtoan]);
            }
            cell(invoice.ngayxuat);cell(Number(invoice.tongtien).toLocaleString('vi-VN')+'đ');
            const state=cell(draft?'Chưa hoàn tất thanh toán':invoiceStatus[Number(invoice.trangthai)] || '');
            if(!draft && [0,1].includes(Number(invoice.trangthai)) && invoice.cancellation_status==='PENDING'){
                const link=document.createElement('button');link.type='button';link.className='cancel-review-link';link.textContent='Đang chờ xét duyệt hủy';link.addEventListener('click',()=>openCancelDecision(invoice));state.append(link);
            }else if(!draft && Number(invoice.trangthai)===3){
                if(invoice.cancellation_reason)note(state,`Lý do hủy: ${invoice.cancellation_reason}`);
                if(invoice.decision_note)note(state,`NV duyệt: ${invoice.decision_note}`);
            }
            const controls=cell('');
            if(!draft){const detail=document.createElement('a');detail.href='../controller/index.php?pg=xetduyetHD&idhoadon='+Number(invoice.idhoadon);detail.textContent='Chi tiết';controls.append(detail);}
            else controls.textContent='Chưa phát hành hóa đơn';
            if(!draft && invoice.refund_status && !['SUCCEEDED','REJECTED'].includes(invoice.refund_status)){
                const b=document.createElement('button');b.type='button';b.textContent='Xác nhận hoàn tiền';b.className='order-refund-action';
                b.addEventListener('click',()=>openRefundConfirm(invoice));
                controls.append(b);
            }
            tbody.append(row);
        }
        if(!data.data.length){const row=document.createElement('tr'),td=document.createElement('td');td.colSpan=9;td.textContent='Không có đơn hàng phù hợp.';row.append(td);tbody.append(row);}
        const pagination=document.getElementById('pagination_invoice');pagination.replaceChildren();
        for(let i=1;i<=data.totalPages;i++){const b=document.createElement('button');b.textContent=i;b.classList.toggle('active',i===Number(data.currentPage));b.addEventListener('click',()=>loadPage(i));pagination.append(b);}
    }catch(error){message.textContent=error.message;}
}
let refundConfirmOrder=0,refundCheckBusy=false;
async function actInvoice(id,action,controls,note=''){
    controls.querySelectorAll('button').forEach(b=>b.disabled=true);
    try{
        const data=await (await fetch('../controller/after-sales.php?action='+action,{method:'POST',body:new URLSearchParams({order_id:id,csrf_token:document.getElementById('admin-after-sales').dataset.csrf,note})})).json();
        if(data.status!=='success')throw Error(data.message);
        document.getElementById('after-sales-message').textContent=data.message;
        await loadPage(invoicePage);return true;
    }catch(error){
        const text=error.message || 'Chưa nhận được kết quả. Vui lòng kiểm tra lại sau.';
        if(action==='confirm-refund')document.getElementById('refund-result-message').textContent=text;
        else{document.getElementById('after-sales-message').textContent=text;document.getElementById('cancel-decision-message').textContent=text;}
        return false;
    }
    finally{controls.querySelectorAll('button').forEach(b=>b.disabled=false);}
}
function openRefundConfirm(invoice){
    refundConfirmOrder=Number(invoice.idhoadon);
    const form=document.getElementById('refund-confirm-form');
    form.reset();
    document.getElementById('refund-result-title').textContent='Xác nhận hoàn tiền — Đơn #'+refundConfirmOrder;
    document.getElementById('refund-result-message').textContent='';
    const amount=Number(invoice.refund_amount || invoice.tongtien || 0).toLocaleString('vi-VN')+'đ';
    const summary=document.getElementById('refund-summary');
    summary.replaceChildren();
    [
        `Mã hóa đơn: #${refundConfirmOrder}`,
        `Khách hàng: #${invoice.idkhachhang}`,
        `Số tiền hoàn: ${amount}`,
        'Lưu ý: Tài khoản nhân viên đang đăng nhập sẽ được ghi nhận là người chịu trách nhiệm hoàn tiền.'
    ].forEach(line=>{const div=document.createElement('div');div.textContent=line;summary.append(div);});
    document.getElementById('refund-result-dialog').showModal();
}
function setupRefundConfirm(){
    const dialog=document.getElementById('refund-result-dialog'),form=document.getElementById('refund-confirm-form');
    if(!dialog || !form)return;
    document.getElementById('close-refund-dialog').addEventListener('click',()=>dialog.close());
    dialog.addEventListener('cancel',event=>{if(refundCheckBusy)event.preventDefault();});
    form.addEventListener('submit',async event=>{
        event.preventDefault();if(refundCheckBusy)return;
        const note=document.getElementById('refund-confirm-note').value.trim();
        refundCheckBusy=true;
        document.getElementById('refund-result-message').textContent='Đang lưu xác nhận hoàn tiền…';
        try{if(await actInvoice(refundConfirmOrder,'confirm-refund',form,note))dialog.close();}
        finally{refundCheckBusy=false;}
    });
}
async function exportRefundListExcel(){
    if(typeof XLSX==='undefined'){alert('Thư viện xuất Excel chưa sẵn sàng. Vui lòng tải lại trang!');return;}
    const btn=document.getElementById('btnExportRefunds');
    const oldText=btn?btn.textContent:'';
    if(btn){btn.disabled=true;btn.textContent='Đang xuất...';}
    try{
        const res=await (await fetch('../controller/after-sales.php?action=refund-export',{cache:'no-store'})).json();
        if(res.status!=='success')throw Error(res.message || 'Không tải được danh sách hoàn tiền.');
        const list=res.data || [];
        if(!list.length){alert('Hiện không có đơn nào đang chờ hoàn tiền (QUEUED).');return;}

        const detailRows=[
            ['DANH SÁCH ĐƠN HÀNG CHỜ HOÀN TIỀN VNPAY (DÀNH CHO KẾ TOÁN)'],
            ['Ngày xuất: '+new Date().toLocaleString('vi-VN')],
            [],
            ['STT','Mã Đơn','Ngày Đặt','Khách Hàng','SĐT Khách','Số Tiền Hoàn (VNĐ)','Mã NV Chịu Trách Nhiệm','Tên NV Phụ Trách','SĐT NV','Trạng Thái']
        ];
        const byStaff=new Map();
        let grandTotal=0;

        list.forEach((item,idx)=>{
            const amt=Number(item.amount)||0;
            grandTotal+=amt;
            const staffKey=item.staff_id?String(item.staff_id):'UNASSIGNED';
            const staffLabel=item.staff_id?('NV'+item.staff_id):'Chưa gán';
            const staffName=item.staff_name || 'Chưa gán (Khách tự hủy ở trạng thái chờ)';
            const staffPhone=item.staff_phone || '';

            detailRows.push([
                idx+1,
                '#'+item.order_id,
                item.ngayxuat || '',
                item.customer_name || ('KH #'+item.customer_id),
                item.customer_phone || '',
                amt,
                staffLabel,
                staffName,
                staffPhone,
                'Chờ hoàn tiền'
            ]);

            if(!byStaff.has(staffKey)){
                byStaff.set(staffKey,{code:staffLabel,name:staffName,phone:staffPhone,count:0,total:0});
            }
            const s=byStaff.get(staffKey);
            s.count+=1;
            s.total+=amt;
        });
        detailRows.push(['TỔNG CỘNG','','','','',grandTotal,'','','',`${list.length} đơn`]);

        const summaryRows=[
            ['TỔNG HỢP TIỀN HOÀN THEO NHÂN VIÊN PHỤ TRÁCH'],
            ['Ngày xuất: '+new Date().toLocaleString('vi-VN')],
            [],
            ['STT','Mã NV','Tên Nhân Viên','SĐT Liên Hệ','Số Đơn Cần Hoàn','Tổng Tiền Cần Chuyển (VNĐ)']
        ];
        let sIdx=1;
        byStaff.forEach(s=>{
            summaryRows.push([sIdx++,s.code,s.name,s.phone,s.count,s.total]);
        });
        summaryRows.push(['TỔNG CỘNG','','','',list.length,grandTotal]);

        const wb=XLSX.utils.book_new();
        const wsDetail=XLSX.utils.aoa_to_sheet(detailRows);
        wsDetail['!cols']=[{wch:6},{wch:10},{wch:13},{wch:22},{wch:14},{wch:20},{wch:18},{wch:28},{wch:14},{wch:16}];
        const wsSummary=XLSX.utils.aoa_to_sheet(summaryRows);
        wsSummary['!cols']=[{wch:6},{wch:12},{wch:30},{wch:16},{wch:18},{wch:26}];
        XLSX.utils.book_append_sheet(wb,wsDetail,'ChiTietHoanTien');
        XLSX.utils.book_append_sheet(wb,wsSummary,'TongHopTheoNhanVien');

        const today=new Date().toISOString().slice(0,10).replace(/-/g,'');
        XLSX.writeFile(wb,`Danh_Sach_Hoan_Tien_${today}.xlsx`);
    }catch(err){
        alert(err.message || 'Lỗi khi xuất danh sách hoàn tiền!');
    }finally{
        if(btn){btn.disabled=false;btn.textContent=oldText;}
    }
}
let cancelDecisionOrder=0,cancelDecisionBusy=false;
function openCancelDecision(invoice){
    cancelDecisionOrder=Number(invoice.idhoadon);
    document.getElementById('cancel-decision-form').reset();
    document.getElementById('cancel-decision-title').textContent='Xét duyệt hủy đơn #'+cancelDecisionOrder;
    document.getElementById('cancel-customer-reason').textContent=invoice.cancellation_reason || 'Khách chưa ghi lý do.';
    document.getElementById('cancel-decision-message').textContent='';
    document.getElementById('cancel-decision-dialog').showModal();
}
function setupCancelDecision(){
    const dialog=document.getElementById('cancel-decision-dialog'),form=document.getElementById('cancel-decision-form');
    document.getElementById('close-cancel-decision').addEventListener('click',()=>dialog.close());
    dialog.addEventListener('cancel',event=>{if(cancelDecisionBusy)event.preventDefault();});
    form.addEventListener('submit',async event=>{
        event.preventDefault();if(cancelDecisionBusy)return;
        const action=event.submitter?.value,note=document.getElementById('cancel-decision-note').value.trim();
        if(!['approve','reject'].includes(action) || !note){document.getElementById('cancel-decision-message').textContent='Vui lòng nhập lý do và chọn duyệt hoặc từ chối.';return;}
        cancelDecisionBusy=true;
        try{if(await actInvoice(cancelDecisionOrder,action,form,note))dialog.close();}
        finally{cancelDecisionBusy=false;}
    });
}
function searchHoaDon(keyword){invoiceParams=new URLSearchParams();if(keyword)invoiceParams.set('search',keyword);loadPage(1);}
function applyFiltersHD(){
    const start=document.getElementById('startDate').value,end=document.getElementById('endDate').value;
    if(start && end && start>end){alert('Ngày bắt đầu không được lớn hơn ngày kết thúc.');return;}
    invoiceParams=new URLSearchParams();
    for(const [key,id] of [['startDate','startDate'],['endDate','endDate'],['city','filterCity'],['status','filterStatus']]){
        const value=document.getElementById(id).value.trim();if(value!=='')invoiceParams.set(key,value);
    }
    document.getElementById('searchHD').value='';loadPage(1);
}
document.addEventListener('DOMContentLoaded',()=>{
    setupCancelDecision();
    setupRefundConfirm();
    loadPage(1);
    fetch('../view/layout/data/tinh_tp.json').then(r=>r.json()).then(data=>{for(const city of Object.values(data)){const option=document.createElement('option');option.value=city.name_with_type;document.getElementById('cityList').append(option);}}).catch(()=>{});
    document.getElementById('searchHD').addEventListener('input',event=>searchHoaDon(event.target.value.trim()));
});

