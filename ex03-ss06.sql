/* Thiết kế I/O & Luồng
Sử dụng cấu trúc CASE WHEN bên trong hàm SUM để tạo bộ lọc dữ liệu ngay khi đang gom nhóm. 
Nếu trạng thái là 'CANCELLED' thì trả về 1, các trường hợp khác trả về 0, giúp hàm tổng chỉ cộng dồn những bản ghi thỏa mãn điều kiện. 
Cách tiếp cận này cho phép đếm riêng biệt các chỉ số khác nhau trên cùng một tập dữ liệu đã GROUP BY */

-- triển khai
select user_id
from bookings
group by user_id
having count(*) >= 10 
and sum(case when status = 'CANCELLED' then 1 else 0 end) > 5;