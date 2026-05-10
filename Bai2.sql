-- Phần A: Phân tích
-- Viết một câu lệnh UPDATE thử chuyển lịch khám có mã appointment_id = 104 từ trạng thái 'Pending' sang 'Completed' để quan sát lỗi do Trigger gây ra.

UPDATE Appointments 
SET status = 'Completed' 
WHERE appointment_id = 104;
-- Cần dùng OLD nếu dùng NEW, Trigger sẽ kiểm tra giá trị đang muốn đổi thành, dẫn đến việc cứ đổi sang 'Completed' là bị lỗi

DROP TRIGGER IF EXISTS PreventStatusRevert;

DELIMITER //
CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF OLD.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000' 
        SET MESSAGE_TEXT = 'Lỗi: Không được phép chỉnh sửa lịch khám đã hoàn tất!';
    END IF;
END //
DELIMITER ;