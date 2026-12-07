/* Shared row builder for the existing refund Excel export. */
(function(root,factory){
    const api=factory();
    if(typeof module==='object' && module.exports)module.exports=api;
    else root.RefundExport=api;
})(typeof globalThis!=='undefined'?globalThis:this,function(){
    'use strict';
    function formatDate(value,time=true){
        const match=String(value || '').match(/^(\d{4})-(\d{2})-(\d{2})(?:[ T](\d{2}):(\d{2}))?/);
        if(!match)return '';
        return `${match[3]}/${match[2]}/${match[1]}`+(time && match[4]?` ${match[4]}:${match[5]}`:'');
    }
    function buildRows(items,now=new Date()){
        const stamp=new Intl.DateTimeFormat('vi-VN',{timeZone:'Asia/Ho_Chi_Minh',year:'numeric',month:'2-digit',day:'2-digit',hour:'2-digit',minute:'2-digit',hourCycle:'h23'}).format(now);
        const pendingRows=[
            ['DANH SÁCH ĐƠN CHỜ HOÀN TIỀN VNPAY'],
            ['Ngày xuất: '+stamp+' (giờ Việt Nam)'],
            ['Tất cả đơn còn chờ hoàn, kể cả từ trước. Nhân viên phụ trách là người duyệt hủy.'],
            ['STT','Mã Đơn','Ngày Đặt','Khách Hàng','SĐT Khách','Số Tiền Hoàn (VNĐ)','Mã NV Duyệt Hủy','Tên NV Duyệt Hủy','SĐT NV Duyệt Hủy','Ngày Duyệt Hủy','Trạng Thái','Ghi Chú Duyệt']
        ];
        const completedRows=[
            ['DANH SÁCH ĐƠN ĐÃ HOÀN TIỀN VNPAY — 7 NGÀY GẦN NHẤT'],
            ['Ngày xuất: '+stamp+' (giờ Việt Nam)'],
            ['Lọc theo ngày hoàn tiền trong 7 ngày trước lúc xuất. Người duyệt hủy và người xác nhận hoàn được ghi riêng.'],
            ['STT','Mã Đơn','Ngày Đặt','Khách Hàng','SĐT Khách','Số Tiền Hoàn (VNĐ)','Mã NV Duyệt Hủy','Tên NV Duyệt Hủy','SĐT NV Duyệt Hủy','Ngày Duyệt Hủy','Mã NV Hoàn','Tên NV Hoàn','SĐT NV Hoàn','Ngày Hoàn Tiền','Trạng Thái','Ghi Chú Hoàn Tiền']
        ];
        const seen=new Set();
        let pendingCount=0,pendingTotal=0,doneCount=0,doneTotal=0;
        for(const item of items){
            if(!['QUEUED','SUCCEEDED'].includes(item.refund_status) || seen.has(String(item.order_id)))continue;
            seen.add(String(item.order_id));
            const amount=Number(item.amount)||0,done=item.refund_status==='SUCCEEDED';
            const target=done?completedRows:pendingRows;
            const row=[target.length-3,'#'+item.order_id,formatDate(item.ngayxuat,false),
                item.customer_name || ('KH #'+item.customer_id),String(item.customer_phone || ''),amount,
                item.approved_staff_id?'NV'+item.approved_staff_id:'Chưa gán',
                item.approved_staff_name || 'Chưa có thông tin',String(item.approved_staff_phone || ''),
                formatDate(item.approved_at || item.refund_created_at)];
            if(done){
                row.push(item.staff_id?'NV'+item.staff_id:'Chưa gán',item.staff_name || 'Chưa có thông tin',
                    String(item.staff_phone || ''),formatDate(item.refunded_at),'Đã hoàn tiền',item.refund_note || '');
                doneCount++;doneTotal+=amount;
            }else{
                row.push('Chờ hoàn tiền',item.decision_note || '');
                pendingCount++;pendingTotal+=amount;
            }
            target.push(row);
        }
        pendingRows.push(['TỔNG CỘNG','','','','',pendingTotal,'','','','',`${pendingCount} đơn`,'']);
        completedRows.push(['TỔNG CỘNG','','','','',doneTotal,'','','','','','','','',`${doneCount} đơn`,'']);
        const parts=new Intl.DateTimeFormat('en-GB',{timeZone:'Asia/Ho_Chi_Minh',year:'numeric',month:'2-digit',day:'2-digit'}).formatToParts(now);
        const part=type=>parts.find(p=>p.type===type).value;
        return {pendingRows,completedRows,count:seen.size,fileDate:part('year')+part('month')+part('day')};
    }
    return {buildRows,formatDate};
});
