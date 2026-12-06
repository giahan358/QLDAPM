(() => {
    const root=document.getElementById('product-reviews');if(!root)return;
    const list=root.querySelector('[data-review-list]'),summary=root.querySelector('[data-review-summary]');
    let current=1;
    async function load(page){
        try{
            const response=await fetch('../controller/product-reviews.php?book_id='+encodeURIComponent(root.dataset.bookId)+'&page='+page,{cache:'no-store'});
            const result=await response.json();if(result.status!=='success')throw Error(result.message);
            const data=result.data;current=data.page;list.replaceChildren();
            summary.textContent=data.total?data.average+'/5 sao · '+data.total+' đánh giá từ khách đã mua hàng':'Chưa có đánh giá cho sản phẩm này.';
            data.reviews.forEach(review=>{
                const card=document.createElement('article');card.className='ub-review-card';
                const name=document.createElement('strong');name.textContent=review.customer_name;
                const stars=document.createElement('div');stars.className='ub-review-stars';stars.textContent='★'.repeat(Number(review.rating))+'☆'.repeat(5-Number(review.rating));stars.setAttribute('aria-label',review.rating+' trên 5 sao');
                const date=document.createElement('p');date.className='ub-review-date';date.textContent=review.created_at;
                const comment=document.createElement('p');comment.textContent=review.comment;
                const images=document.createElement('div');images.className='ub-review-images';
                review.images.forEach(filename=>{const link=document.createElement('a');link.href='../../uploads/reviews/'+encodeURIComponent(filename);link.target='_blank';link.rel='noopener';const img=document.createElement('img');img.src=link.href;img.alt='Ảnh sản phẩm khách đã nhận';img.loading='lazy';link.append(img);images.append(link);});
                card.append(name,stars,date,comment,images);list.append(card);
            });
            root.querySelector('[data-review-prev]').disabled=current<=1;
            root.querySelector('[data-review-next]').disabled=current*10>=data.total;
            root.querySelector('[data-review-page]').textContent=data.total?'Trang '+current:'';
        }catch(error){summary.textContent=error.message || 'Không tải được đánh giá.';}
    }
    root.querySelector('[data-review-prev]').addEventListener('click',()=>load(current-1));
    root.querySelector('[data-review-next]').addEventListener('click',()=>load(current+1));load(1);
})();
