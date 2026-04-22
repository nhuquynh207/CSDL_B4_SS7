/*
1.NOT IN (1, 2, NULL):
Hai điều kiện đầu thì bình thường. Nhưng đến “khác NULL” thì SQL không thể xác định đúng hay sai, vì trong SQL, NULL nghĩa là “không biết giá trị là gì”. So sánh với “không biết” thì kết quả cũng là không biết → UNKNOWN.

Mà trong mệnh đề WHERE:
Chỉ những gì chắc chắn đúng (TRUE) mới được giữ lại
Còn FALSE hoặc UNKNOWN đều bị loại
Vì có dính đến UNKNOWN, nên toàn bộ điều kiện bị coi như “không thỏa” → tất cả các dòng đều bị loại → kết quả rỗng.

2.Giải pháp: loại bỏ NULL ngay từ subquery

*/

-- thực thi
SELECT *
FROM Courses
WHERE id NOT IN (
    SELECT course_id
    FROM Enrollments
    WHERE course_id IS NOT NULL
);