CALL AddInventory(10, -500);

-- Giải thích: Lệnh UPDATE thực hiện phép cộng stock_quantity + p_quantity. Khi p_quantity là số âm, phép toán trở thành phép trừ, làm giảm tồn kho thay vì tăng lên.

DROP PROCEDURE IF EXISTS AddInventory;

DELIMITER //

CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
    IF p_quantity > 0 THEN
        UPDATE Inventory 
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;
        SELECT 'Success' AS Message;
    ELSE
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Số lượng nhập kho phải lớn hơn 0';
    END IF;
END //

DELIMITER ;