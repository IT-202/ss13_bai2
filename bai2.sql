USE RikkeiClinicDB ;

-- PHẦN A: PHÂN TÍCH
-- Câu lệnh UPDATE để quan sát lỗi
UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 104;

/*
Giải thích:
- Phải dùng OLD vì OLD.status là trạng thái TRƯỚC khi UPDATE, tức là trạng thái hiện tại của lịch khám.
- Dùng NEW.status chỉ cho biết người dùng đang muốn đổi sang gì, không phản ánh trạng thái gốc cần bảo vệ.
*/

-- PHẦN B: SỬA CHỮA MÃ NGUỒN
DROP TRIGGER IF EXISTS PreventStatusRevert;

DELIMITER //

CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF OLD.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Lỗi: Không được phép thao tác trên lịch khám này!';
    END IF;
END //

DELIMITER ;