
$(document).ready(function() {

    // Hàm xử lý tìm kiếm
    function performSearch(keyword, category, minPrice, maxPrice, page = 1) {

        var currentPage = new URLSearchParams(window.location.search).get('pg');

        // Kiểm tra điều kiện tìm kiếm
        var hasKeyword = keyword.trim() !== '';
        var hasCategory = category !== 'all';
        var hasPriceFilter = minPrice !== '' || maxPrice !== '';

        // Nếu đang ở trang chủ
        if (currentPage !== 'timkiem') {

            // Chưa nhập từ khóa và chưa chọn bộ lọc
            // thì không làm gì, tránh ghi đè sách trang chủ
            if (!hasKeyword && !hasCategory && !hasPriceFilter) {
                return;
            }

            // Có điều kiện tìm kiếm thì chuyển sang trang tìm kiếm
            window.location.href =
                '../controller/index.php?pg=timkiem&keyword=' + encodeURIComponent(keyword) +
                '&category=' + encodeURIComponent(category) +
                '&min-price=' + encodeURIComponent(minPrice) +
                '&max-price=' + encodeURIComponent(maxPrice) +
                '&page=' + page;

            return;
        }

        // Nếu đang ở trang tìm kiếm nhưng chưa có điều kiện
        if (!hasKeyword && !hasCategory && !hasPriceFilter) {
            $('.block-list-item-khuyen-mai').html(
                '<div class="item-product"><p>Vui lòng nhập từ khóa hoặc chọn bộ lọc!</p></div>'
            );

            $('.result-search h1').html('Tìm kiếm');
            $('.block-pagination ul').empty();
            return;
        }

        // Cập nhật URL mà không tải lại trang
        var newUrl =
            '../controller/index.php?pg=timkiem&keyword=' + encodeURIComponent(keyword) +
            '&category=' + encodeURIComponent(category) +
            '&min-price=' + encodeURIComponent(minPrice) +
            '&max-price=' + encodeURIComponent(maxPrice) +
            '&page=' + page;

        window.history.pushState({}, '', newUrl);

        // Gửi yêu cầu AJAX
        $.ajax({
            url: '../controller/search.php',
            method: 'POST',
            data: {
                keyword: keyword,
                category: category,
                min_price: minPrice,
                max_price: maxPrice,
                page: page
            },
            dataType: 'json',

            success: function(response) {

                if (response.status === 'success') {

                    // Cập nhật tiêu đề kết quả
                    var resultTitle = 'Tìm kiếm được <span>' +
                        response.total_results +
                        '</span> kết quả';

                    if (hasKeyword) {
                        resultTitle += ' cho từ khóa <span>"' +
                            $('<div>').text(keyword).html() +
                            '"</span>';
                    }

                    $('.result-search h1').html(resultTitle);

                    // Cập nhật danh sách sách
                    var $productList = $('.block-list-item-khuyen-mai');
                    $productList.empty();

                    if (response.data.length > 0) {

                        response.data.forEach(function(book) {

                            var discountPrice = Number(book.gia);
                            var originalPrice = Math.round(discountPrice * 1.2);

                            var discountPercent = discountPrice > 0
                                ? Math.round(
                                    ((originalPrice - discountPrice) / originalPrice) * 100
                                )
                                : 0;

                            var bookHtml = `
                                <div class="item-product">
                                    <div class="box-item-product">
                                        <div class="img-item-product">
                                            <a href="../controller/index.php?pg=chitietsp&id=${book.idsach}">
                                                <img src="../../${book.anhbia}" alt="${book.tensach}">
                                            </a>
                                        </div>

                                        <div class="box-description-item">
                                            <a href="../controller/index.php?pg=chitietsp&id=${book.idsach}">
                                                <h1>${book.tensach}</h1>
                                            </a>

                                            <div class="price">
                                                <span>
                                                    <b>${discountPrice.toLocaleString('vi-VN')}</b>
                                                </span>

                                                <span class="price-old">
                                                    <del>${originalPrice.toLocaleString('vi-VN')}</del>
                                                    <label class="label-discount">${discountPercent}%</label>
                                                </span>
                                            </div>

                                            <div class="box-add-to-card">
                                                <i class="icon-cart dataModal"
                                                   data-id="modal-them-vao-gio-hang"
                                                   data-idsach="${book.idsach}">
                                                </i>

                                                <button class="green buy-now"
                                                        data-idsach="${book.idsach}">
                                                    Mua ngay
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            `;

                            $productList.append(bookHtml);
                        });

                    } else {
                        $productList.html(
                            '<div class="item-product"><p>Không tìm thấy sách nào phù hợp.</p></div>'
                        );
                    }

                    // Cập nhật phân trang
                    var $pagination = $('.block-pagination ul');
                    $pagination.empty();

                    if (response.total_pages > 1) {

                        // Nút trang trước
                        $pagination.append(`
                            <li>
                                <a href="#" class="page-link"
                                   data-page="${response.current_page - 1}"
                                   ${response.current_page <= 1
                                       ? 'style="pointer-events: none; opacity: 0.5;"'
                                       : ''}>
                                    <i class="icon-btn-pre"></i>
                                </a>
                            </li>
                        `);

                        // Các số trang
                        for (var i = 1; i <= response.total_pages; i++) {

                            $pagination.append(`
                                <li ${i === response.current_page ? 'class="active"' : ''}>
                                    <a href="#" class="page-link" data-page="${i}">
                                        ${i}
                                    </a>
                                </li>
                            `);
                        }

                        // Nút trang sau
                        $pagination.append(`
                            <li>
                                <a href="#" class="page-link"
                                   data-page="${response.current_page + 1}"
                                   ${response.current_page >= response.total_pages
                                       ? 'style="pointer-events: none; opacity: 0.5;"'
                                       : ''}>
                                    <i class="icon-btn-next"></i>
                                </a>
                            </li>
                        `);
                    }

                } else {

                    $('.block-list-item-khuyen-mai').html(
                        '<div class="item-product"><p>Đã xảy ra lỗi khi tìm kiếm.</p></div>'
                    );

                    $('.result-search h1').html('Tìm kiếm');
                    $('.block-pagination ul').empty();
                }
            },

            error: function() {

                $('.block-list-item-khuyen-mai').html(
                    '<div class="item-product"><p>Đã xảy ra lỗi khi tìm kiếm.</p></div>'
                );

                $('.result-search h1').html('Tìm kiếm');
                $('.block-pagination ul').empty();
            }
        });
    }

    // Hàm debounce
    function debounce(func, wait) {
        var timeout;

        return function() {
            var context = this;
            var args = arguments;

            clearTimeout(timeout);

            timeout = setTimeout(function() {
                func.apply(context, args);
            }, wait);
        };
    }

    // Lấy dữ liệu từ các ô tìm kiếm
    function triggerSearch() {

        var keyword = $('input[name="keyword"]').val().trim();
        var category = $('#category').val() || 'all';
        var minPrice = $('input[name="min-price"]').val() || '';
        var maxPrice = $('input[name="max-price"]').val() || '';

        performSearch(keyword, category, minPrice, maxPrice);
    }

    // Lấy tham số từ URL
    function getUrlParams() {

        var params = new URLSearchParams(window.location.search);

        return {
            keyword: params.get('keyword') || '',
            category: params.get('category') || 'all',
            minPrice: params.get('min-price') || '',
            maxPrice: params.get('max-price') || '',
            page: parseInt(params.get('page')) || 1
        };
    }

    // Khởi tạo tìm kiếm khi tải trang tìm kiếm
    var params = getUrlParams();

    if (new URLSearchParams(window.location.search).get('pg') === 'timkiem') {

        $('input[name="keyword"]').val(params.keyword);
        $('#category').val(params.category);
        $('input[name="min-price"]').val(params.minPrice);
        $('input[name="max-price"]').val(params.maxPrice);

        performSearch(
            params.keyword,
            params.category,
            params.minPrice,
            params.maxPrice,
            params.page
        );
    }

    // Submit form tìm kiếm
    $('form[action="../controller/index.php"]').on('submit', function(e) {
        e.preventDefault();
        triggerSearch();
    });

    // Nhập từ khóa
    $('input[name="keyword"]').on('input', debounce(triggerSearch, 600));

    // Chọn danh mục
    $('#category').on('change', triggerSearch);

    // Nhập giá thấp nhất
    $('input[name="min-price"]').on('input', debounce(triggerSearch, 600));

    // Nhập giá cao nhất
    $('input[name="max-price"]').on('input', debounce(triggerSearch, 600));

    // Xử lý phân trang bằng sự kiện delegation
    $(document).on('click', '.page-link', function(e) {

        e.preventDefault();

        var newPage = parseInt($(this).data('page'));

        if (isNaN(newPage) || newPage < 1) {
            return;
        }

        var keyword = $('input[name="keyword"]').val().trim();
        var category = $('#category').val() || 'all';
        var minPrice = $('input[name="min-price"]').val() || '';
        var maxPrice = $('input[name="max-price"]').val() || '';

        performSearch(keyword, category, minPrice, maxPrice, newPage);
    });

});
