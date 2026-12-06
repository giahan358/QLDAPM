(() => {
    'use strict';
    const root=document.getElementById('user-after-sales');if(!root)return;
    const cancel=document.getElementById('cancel-order-dialog'),review=document.getElementById('review-order-dialog');
    const form=document.getElementById('review-order-form'),select=document.getElementById('review-book');
    let reviewOrder=0,cancelOrder=0,urls=[],generation=0;
    const message=(dialog,text)=>dialog.querySelector('.ub-form-message').textContent=text;
    function resetImages(){urls.forEach(URL.revokeObjectURL);urls=[];document.getElementById('review-image-previews').replaceChildren();}
    document.querySelectorAll('[data-close-dialog]').forEach(b=>b.addEventListener('click',()=>b.closest('dialog').close()));
    async function products(order){
        const response=await fetch('../controller/after-sales.php?action=review-products&order_id='+order,{cache:'no-store'});
        const result=await response.json();if(result.status!=='success')throw Error(result.message);return result.data;
    }
    async function openReview(order){
        const current=++generation;reviewOrder=order;form.reset();resetImages();select.replaceChildren();message(review,'Đang tải sản phẩm…');
        form.dataset.allowed='false';form.querySelector('[type=submit]').disabled=true;if(!review.open)review.showModal();
        try{
            const data=await products(order);if(current!==generation)return;
            document.getElementById('review-order-deadline').textContent=data.deadline?'Bạn có thể đánh giá đến '+data.deadline+'.':'Đơn chưa có thời điểm nhận hàng.';
            select.add(new Option('Chọn sản phẩm',''));
            data.products.forEach(book=>{const option=new Option(book.tensach+(book.review_id?' — Đã đánh giá':''),book.idsach);option.disabled=!!book.review_id;select.add(option);});
            const remaining=data.products.filter(p=>!p.review_id);
            form.dataset.allowed=data.eligible && remaining.length?'true':'false';
            message(review,!data.eligible?'Đã hết thời hạn đánh giá hoặc đơn chưa được nhận.':remaining.length?'':'Bạn đã đánh giá tất cả sản phẩm trong đơn.');
            form.querySelector('[type=submit]').disabled=!data.eligible || !remaining.length;
            if(remaining.length===1)select.value=remaining[0].idsach;
        }catch(error){message(review,error.message || 'Không tải được sản phẩm.');}
    }
    document.addEventListener('click',event=>{
        const b=event.target.closest('[data-after-sales]');if(!b)return;
        const id=Number(b.dataset.orderId);
        if(b.dataset.afterSales==='review'){openReview(id);return;}
        cancelOrder=id;document.getElementById('cancel-order-form').reset();message(cancel,'');
        document.getElementById('cancel-order-code').textContent='#'+id;
        document.getElementById('cancel-order-help').textContent=b.dataset.shipping==='1'?'Đơn đang giao. Cửa hàng sẽ xét duyệt yêu cầu hủy; nếu được duyệt và đã thanh toán VNPAY, thông tin nhân viên hỗ trợ hoàn tiền sẽ hiển thị trong Lịch sử mua hàng.':'Nếu là đơn COD đang chờ, đơn sẽ được hủy ngay. Nếu là đơn đã thanh toán VNPAY, cửa hàng sẽ xét duyệt hủy và hiển thị thông tin nhân viên hỗ trợ hoàn tiền.';
        cancel.showModal();
    });
    window.addEventListener('unibook:received',event=>openReview(Number(event.detail.orderId)));
    async function submit(dialog,data,action){
        const button=dialog.querySelector('[type=submit]');button.disabled=true;message(dialog,'Đang xử lý…');
        try{
            data.set('csrf_token',root.dataset.csrf);
            const response=await fetch('../controller/after-sales.php?action='+action,{method:'POST',body:data});
            const result=await response.json();if(result.status!=='success')throw Error(result.message);
            window.dispatchEvent(new Event('unibook:orders-changed'));
            if(action==='review'){await openReview(reviewOrder);message(review,result.message);}
            else {dialog.close();alert(result.message);}
        }catch(error){message(dialog,error.message || 'Chưa nhận được kết quả. Vui lòng kiểm tra lại đơn hàng.');}
        finally{button.disabled=action==='review' && form.dataset.allowed!=='true';}
    }
    document.getElementById('cancel-order-form').addEventListener('submit',event=>{event.preventDefault();const data=new FormData(event.target);data.set('order_id',cancelOrder);submit(cancel,data,'cancel');});
    form.addEventListener('submit',event=>{event.preventDefault();const data=new FormData(form);data.set('order_id',reviewOrder);submit(review,data,'review');});
    document.getElementById('review-images').addEventListener('change',event=>{
        resetImages();const files=[...event.target.files];
        if(files.length>3 || files.some(file=>file.size>2*1024*1024)){event.target.value='';message(review,'Chọn tối đa 3 ảnh, mỗi ảnh không quá 2 MB.');return;}
        files.forEach(file=>{const url=URL.createObjectURL(file);urls.push(url);const img=document.createElement('img');img.src=url;img.alt='Ảnh sản phẩm bạn chọn';document.getElementById('review-image-previews').append(img);});
    });
})();
