-- bài 1

SELECT COUNT(*) AS total_products
FROM Products;


SELECT SUM(total_amount) AS total_revenue
FROM Orders;

SELECT AVG(price) AS average_price
FROM Products;

SELECT MAX(total_amount) AS max_order_amount
FROM Orders;

SELECT MIN(total_amount) AS min_order_amount
FROM Orders;

SELECT COUNT(*) AS hanoi_customers_count
FROM Customers
WHERE city = 'Hanoi';


-- bài 2

SELECT COUNT(*) AS number_of_employees
FROM Employees;

SELECT SUM(salary) AS total_monthly_salary
FROM Employees;

SELECT AVG(salary) AS average_salary
FROM Employees;

SELECT MAX(salary) AS highest_salary
FROM Employees;

SELECT MIN(salary) AS lowest_salary
FROM Employees;

SELECT MIN(hire_date) AS earliest_hire_date
FROM Employees;

SELECT SUM(salary) AS it_department_salary
FROM Employees
WHERE department = 'IT';


-- bài 3 

SELECT COUNT(*) AS total_books
FROM Books;

SELECT SUM(pages) AS total_pages_in_library
FROM Books;

SELECT AVG(pages) AS average_pages_per_book
FROM Books;

SELECT MIN(publication_year) AS oldest_book_year
FROM Books;

SELECT MAX(publication_year) AS newest_book_year
FROM Books;

SELECT MIN(borrow_date) AS first_borrow_date
FROM BorrowingRecords;

SELECT COUNT(*) AS books_after_2000
FROM Books
WHERE publication_year > 2000;


-- bài 4

SELECT category, COUNT(*) AS number_of_products
FROM Products
GROUP BY category;

SELECT customer_id, SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id;

SELECT category,
       COUNT(*) AS product_count,
       AVG(price) AS avg_price,
       MAX(price) AS max_price,
       MIN(price) AS min_price
FROM Products
GROUP BY category;

SELECT customer_id, SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id
HAVING SUM(total_amount) > 1000;

SELECT category, COUNT(*) AS product_count
FROM Products
GROUP BY category
HAVING COUNT(*) > 5;

SELECT customer_id, SUM(total_amount) AS total_spent
FROM Orders
GROUP BY customer_id
ORDER BY total_spent DESC
LIMIT 3;


-- bài 5

SELECT SUM(total_amount) AS total_revenue
FROM Sales
WHERE transaction_date BETWEEN '2023-10-01' AND '2023-10-31';

SELECT COUNT(*) AS total_transactions
FROM Sales
WHERE transaction_date BETWEEN '2023-10-01' AND '2023-10-31';

SELECT AVG(total_amount) AS average_invoice_value
FROM Sales
WHERE transaction_date BETWEEN '2023-10-01' AND '2023-10-31';

SELECT MAX(total_amount) AS highest_invoice_value, MIN(total_amount) AS lowest_invoice_value
FROM Sales
WHERE transaction_date BETWEEN '2023-10-01' AND '2023-10-31';

SELECT MIN(transaction_date) AS first_transaction_date, MAX(transaction_date) AS last_transaction_date
FROM Sales
WHERE transaction_date BETWEEN '2023-10-01' AND '2023-10-31';


-- bài 6

SELECT 
    ten_goi,
    COUNT(*) AS so_luot_dang_ky,
    SUM(phi_hang_thang) AS tong_doanh_thu
FROM DangKyGoi
GROUP BY ten_goi;

SELECT 
    ma_khach_hang,
    SUM(phi_hang_thang) AS tong_chi_tieu,
    COUNT(*) AS so_goi_da_mua,
    MIN(ngay_bat_dau) AS ngay_tham_gia_dau_tien
FROM DangKyGoi
GROUP BY ma_khach_hang;



-- bài 7

SELECT 
    ten_san_pham,
    SUM(so_luong) AS tong_so_ly_ban,
    SUM(thanh_tien) AS tong_doanh_thu,
    COUNT(DISTINCT ma_don_hang) AS so_don_hang_chua_sp
FROM ChiTietDonHang
GROUP BY ten_san_pham;

SELECT 
    ten_san_pham,
    SUM(so_luong) AS tong_so_ly_ban,
    SUM(thanh_tien) AS tong_doanh_thu,
    COUNT(DISTINCT ma_don_hang) AS so_don_hang_chua_sp
FROM ChiTietDonHang
GROUP BY ten_san_pham;

/*
Phân loại sản phẩm:

- "Ngôi sao" (Top 2 sản phẩm có hiệu suất tốt nhất):
    - Sản phẩm có tổng doanh thu cao nhất và số lượng bán cao.
    - Sản phẩm có nhiều đơn hàng, nghĩa là chúng phổ biến và được khách hàng ưa chuộng.
    - Ví dụ: "Cà Phê Sữa" có doanh thu cao và bán chạy nhất.

- "Cần xem xét" (Top 2 sản phẩm có hiệu suất thấp nhất):
    - Sản phẩm có doanh thu thấp và ít được bán, ít đơn hàng.
    - Có thể là sản phẩm mới, hoặc có thể do khách hàng không ưa chuộng.
    - Ví dụ: "Trà Đào Cam Sả" có doanh thu không cao và số lượng đơn hàng ít.

Lý do phân loại:
- Chúng tôi sẽ lựa chọn sản phẩm "ngôi sao" dựa trên doanh thu và độ phổ biến (số lượng đơn hàng). Những sản phẩm này cần được thúc đẩy thêm thông qua các chương trình khuyến mãi hoặc marketing.
- Những sản phẩm "cần xem xét" sẽ cần sự cải tiến hoặc thay đổi, vì chúng có doanh thu và mức độ phổ biến thấp.

Đề xuất chiến lược:
- Đối với sản phẩm "ngôi sao", hãy đề xuất giảm giá cho khách hàng trung thành hoặc các chương trình tặng kèm (ví dụ: giảm giá 10% cho khách hàng mua 5 ly "Cà Phê Sữa").
- Đối với sản phẩm "cần xem xét", có thể thử thay đổi công thức hoặc làm mới món uống (ví dụ: cải tiến hương vị hoặc thêm một tùy chọn mới) để tạo sự thu hút khách hàng.
*/



-- bài 8

SELECT 
    ma_khach_hang,
    SUM(tong_gia_tri) AS tong_chi_tieu,
    COUNT(ma_don_hang) AS tong_so_don_hang,
    AVG(tong_gia_tri) AS chi_tieu_trung_binh,
    MIN(ngay_dat_hang) AS ngay_dau_tien,
    MAX(ngay_dat_hang) AS ngay_gan_nhat
FROM DonHang
GROUP BY ma_khach_hang;

/*
Hệ thống phân hạng khách hàng:

- **Hạng Bạc**:
    - **Tiêu chí Phân hạng**:
        - Tổng chi tiêu > 500,000 VND.
        - Có ít nhất 1 đơn hàng.
    - **Quyền lợi Đặc biệt**:
        - Giảm giá 5% cho tất cả các đơn hàng.
        - Miễn phí giao hàng cho đơn hàng trên 500,000 VND.
    
- **Hạng Vàng**:
    - **Tiêu chí Phân hạng**:
        - Tổng chi tiêu > 1,500,000 VND.
        - Có ít nhất 3 đơn hàng.
        - Ngày mua hàng gần nhất không quá 6 tháng.
    - **Quyền lợi Đặc biệt**:
        - Giảm giá 10% cho tất cả các đơn hàng.
        - Miễn phí giao hàng cho tất cả các đơn hàng.
        - Quà tặng sinh nhật (voucher hoặc sản phẩm nhỏ).
    
- **Hạng Bạch Kim**:
    - **Tiêu chí Phân hạng**:
        - Tổng chi tiêu > 3,000,000 VND.
        - Có ít nhất 5 đơn hàng.
        - Ngày mua hàng gần nhất không quá 3 tháng.
    - **Quyền lợi Đặc biệt**:
        - Giảm giá 15% cho tất cả các đơn hàng.
        - Miễn phí giao hàng không giới hạn.
        - Quà tặng đặc biệt (voucher lớn, quà tặng cao cấp).
        - Quyền lợi ưu tiên (quản lý đơn hàng riêng, hỗ trợ khách hàng ưu tiên).

Lý do phân loại và tiêu chí:
- **Hạng Bạc**: Đây là nhóm khách hàng trung thành nhưng chưa chi tiêu quá nhiều. Họ có thể là khách hàng mới hoặc những khách hàng mua sắm ít nhưng ổn định. Các quyền lợi của họ cần giúp khuyến khích mua sắm nhiều hơn, như giảm giá cơ bản và miễn phí giao hàng cho các đơn hàng lớn hơn.
  
- **Hạng Vàng**: Đây là nhóm khách hàng có mức chi tiêu và hoạt động ổn định. Họ có thể là những người mua sắm thường xuyên và có thể đã mua được vài lần trong 6 tháng qua. Các quyền lợi như giảm giá cao hơn, miễn phí giao hàng cho tất cả đơn hàng, và quà tặng sinh nhật sẽ thúc đẩy họ duy trì hành vi mua sắm.

- **Hạng Bạch Kim**: Đây là nhóm khách hàng VIP, có chi tiêu cao và có thể đã mua sắm nhiều lần trong thời gian gần đây. Họ là những khách hàng trung thành nhất và xứng đáng nhận những quyền lợi đặc biệt. Giảm giá cao, miễn phí giao hàng không giới hạn và quà tặng đặc biệt sẽ làm họ cảm thấy mình được trân trọng và tiếp tục trung thành với thương hiệu.

Lý do sử dụng các ngưỡng này:
- Các ngưỡng chi tiêu và số lượng đơn hàng được đặt dựa trên phân bổ thực tế của dữ liệu trong bảng `DonHang`, với sự phân biệt rõ ràng giữa các nhóm khách hàng. Mục tiêu là tạo ra các hạng khách hàng sao cho các khách hàng có thể đạt được hạng cao hơn thông qua việc tăng chi tiêu và mua sắm thường xuyên.
*/




