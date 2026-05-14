USE RikkeiClinicDB;

DELIMITER //
DROP PROCEDURE GetPatientDebt;
CREATE PROCEDURE GetPatientDebt(
    IN p_patient_id INT,
    IN p_phone VARCHAR(15),
    OUT total_debt DECIMAL(18,2),
    OUT message VARCHAR(100)
)
BEGIN

    --  NULL cả 2
    IF p_patient_id IS NULL AND p_phone IS NULL THEN
        SET total_debt = 0;
        SET message = 'Loi khong co du lieu';

    -- Tìm theo ID
    ELSEIF p_patient_id IS NOT NULL THEN

        SELECT total_due
        INTO total_debt
        FROM Patient_Invoices
        WHERE patient_id = p_patient_id;

        IF total_debt IS NULL THEN
            SET total_debt = 0;
            SET message = 'Khong tim thay benh nhan';
        ELSE
            SET message = 'Tra cuu thanh cong';
        END IF;

    -- Tìm theo phone
    ELSE

        SELECT pi.total_due
        INTO total_debt
        FROM Patient_Invoices pi
        JOIN Patients p
        ON pi.patient_id = p.patient_id
        WHERE p.phone = p_phone;

        IF total_debt IS NULL THEN
            SET total_debt = 0;
            SET message = 'Khong tim thay benh nhan';
        ELSE
            SET message = 'Tra cuu thanh cong';
        END IF;

    END IF;

END //

DELIMITER ;

CALL GetPatientDebt(NULL, NULL, @debt, @msg);
SELECT @debt, @msg;

CALL GetPatientDebt(1, NULL, @debt, @msg);
SELECT @debt, @msg;

CALL GetPatientDebt(NULL, '0912222333', @debt, @msg);
SELECT @debt, @msg;