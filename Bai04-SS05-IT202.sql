-- Giải pháp 1: 
SELECT *
FROM orders
  WHERE reason ='KHACH_HUY'
  OR reason ='QUAN_DONG_CUA'
  OR reason ='KHONG_CO_TAI_XE'
  OR reason ='BOMM_HANG';
  -- Giải pháp 2:
  SELECT *
  FROM orders
  WHERE reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOMM_HANG');
  
  -- 2. Bảng so sánh: Logic OR vs. Tập hợp IN
/*
 Tiêu chí  Giải pháp 1: Dùng logic OR  Giải pháp 2: Tập hợp IN (...) 

Mức độ code sạch: rườm rà, lặp lại tên cột `reason` nhiều lần. Khó đọc khi danh sách dài.   | Rất gọn gàng, chỉ cần liệt kê các giá trị trong ngoặc.
Khả năng mở rộng: Rất kém. Nếu sếp muốn lọc 20 nguyên nhân, câu lệnh sẽ cực kỳ dài và dễ sai sót.    | Rất tốt. Chỉ cần thêm giá trị vào mảng hiện có, cấu trúc câu lệnh không đổi.
Hiệu năng (SQL Engine): SQL phải đánh giá từng biểu thức riêng biệt. Với danh sách lớn, có thể chậm hơn.   | SQL Engine tối ưu hóa `IN` bằng cách sắp xếp danh sách và tìm kiếm nhị phân hoặc dùng bảng băm (Hash Table), thường nhanh hơn nhiều.
*/

-- code backend change
/*
Cách 1: Trả về mảng rỗng luôn mà không cần gọi Database để tiết kiệm tài nguyên
    return []; 
    
Cách 2: Nếu nghiệp vụ yêu cầu "mảng rỗng nghĩa là lấy tất cả", hãy bỏ điều kiện WHERE
     query = "SELECT * FROM Orders";
} else {
    // Nếu có dữ liệu mới chạy SQL
    executeSQL(reasons);
}
*/
