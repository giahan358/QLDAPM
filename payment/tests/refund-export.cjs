const assert=require('node:assert/strict');
const fs=require('node:fs');
const vm=require('node:vm');
const path=require('node:path');
const base=path.resolve(__dirname,'../../admin/admin/view/layout/js');
const RefundExport=require(path.join(base,'refund-export.js'));
const XLSX=require(path.join(base,'xlsx.full.min.js'));
const now=new Date('2026-12-06T18:30:00Z'); // Dec 7 in Vietnam, Dec 6 UTC.
const pending={order_id:71,amount:'45000',refund_status:'QUEUED',ngayxuat:'2026-12-06',customer_name:'Khách A',customer_phone:'0989898989',approved_staff_id:1,approved_staff_name:'Người duyệt A',approved_staff_phone:'0999888777',approved_at:'2026-12-06 17:02:34',decision_note:'Duyệt hủy'};
const done={...pending,order_id:70,amount:'405000',refund_status:'SUCCEEDED',staff_id:2,staff_name:'Người hoàn B',staff_phone:'0900000002',refunded_at:'2026-12-07 01:15:59',refund_note:'Hoàn tiền test'};
const report=RefundExport.buildRows([pending,done],now);
assert.equal(report.count,2);
assert.equal(report.fileDate,'20261207');
assert.match(report.completedRows[0][0],/7 NGÀY GẦN NHẤT/);
assert.match(report.pendingRows[2][0],/Tất cả đơn còn chờ hoàn/);
const p=report.pendingRows[4],d=report.completedRows[4];
assert.equal(p[1],'#71');assert.equal(d[1],'#70');
assert.equal(p[10],'Chờ hoàn tiền');assert.equal(d[14],'Đã hoàn tiền');
assert.equal(d[7],'Người duyệt A');assert.equal(d[11],'Người hoàn B');
assert.equal(d[8],'0999888777');assert.equal(d[12],'0900000002');
assert.equal(d[9],'06/12/2026 17:02');assert.equal(d[13],'07/12/2026 01:15');
assert.equal(d[15],'Hoàn tiền test');
assert.equal(report.pendingRows.at(-1)[5],45000);assert.equal(report.completedRows.at(-1)[5],405000);
assert.equal(report.pendingRows.length,6);assert.equal(report.completedRows.length,6);
const doneOnly=RefundExport.buildRows([done],now);
assert.equal(doneOnly.pendingRows.length,5);assert.equal(doneOnly.pendingRows.at(-1)[5],0);
assert.equal(doneOnly.completedRows.length,6);
assert.equal(RefundExport.buildRows([done,done],now).count,1,'Duplicate order not double counted');
const transitioned=RefundExport.buildRows([{...pending,refund_status:'SUCCEEDED',staff_id:2,refunded_at:'2026-12-07 01:00:00'}],now);
assert.equal(transitioned.pendingRows.length,5);assert.equal(transitioned.completedRows[4][1],'#71');
const legacy=RefundExport.buildRows([{...done,approved_staff_id:null,approved_staff_name:null,approved_staff_phone:null,approved_at:null}],now);
assert.equal(legacy.completedRows[4][6],'Chưa gán','Do not substitute completer for missing approver');
assert.equal(RefundExport.buildRows([],now).count,0);
// Execute the actual button handler with a fake read-only endpoint and the real SheetJS library.
let written=null,alerts=[];
const button={textContent:'Xuất danh sách hoàn tiền (Excel)',disabled:false};
const sandbox={RefundExport,XLSX:{...XLSX,writeFile:(book,name)=>written={book,name}},
 document:{getElementById:()=>button,addEventListener:()=>{}},
 fetch:async()=>({json:async()=>({status:'success',data:[pending,done]})}),
 alert:message=>alerts.push(message),URLSearchParams,Date,Intl,console};
vm.createContext(sandbox);
vm.runInContext(fs.readFileSync(path.join(base,'hoadon.js'),'utf8'),sandbox);
(async()=>{
 await sandbox.exportRefundListExcel();
 assert.ok(written);assert.equal(button.disabled,false);assert.equal(alerts.length,0);
 const bytes=XLSX.write(written.book,{type:'buffer',bookType:'xlsx'});
 const book=XLSX.read(bytes,{type:'buffer',cellNF:true});
 assert.deepEqual(book.SheetNames,['ChoHoanTien','DaHoanTien']);
 const rows=XLSX.utils.sheet_to_json(book.Sheets.DaHoanTien,{header:1,defval:''});
 assert.equal(rows[4][11],'Người hoàn B');assert.equal(rows[4][12],'0900000002');
 assert.equal(rows.at(-1)[5],405000);assert.equal(book.Sheets.DaHoanTien.F5.z,'#,##0');
 written=null;sandbox.fetch=async()=>({json:async()=>({status:'success',data:[done]})});
 await sandbox.exportRefundListExcel();assert.ok(written,'Button exports after all refunds are completed');
 console.log('PASS refund export: separate status sheets, separate employees/dates, independent totals, state transition and completed-only export, XLSX round trip and real button handler.');
})().catch(e=>{console.error(e);process.exitCode=1;});
