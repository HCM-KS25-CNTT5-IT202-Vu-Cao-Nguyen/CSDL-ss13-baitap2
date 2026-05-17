-- Phần A

UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 104;

-- Giải thích:
-- Phải dùng OLD vì cần kiểm tra trạng thái hiện tại trước khi UPDATE.
-- NEW là giá trị sau cập nhật nên sẽ làm chặn luôn các cập nhật hợp lệ sang 'Completed'.



-- Phần B

DROP TRIGGER IF EXISTS PreventStatusRevert;

DELIMITER //

CREATE TRIGGER PreventStatusRevert
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF OLD.status = 'Completed' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Khong duoc thay doi lich kham da Completed';
    END IF;
END //

DELIMITER ;