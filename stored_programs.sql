USE flightradar_db;

DROP TABLE IF EXISTS pilot_note;
CREATE TABLE pilot_note (
    note_id INT AUTO_INCREMENT PRIMARY KEY,
    pilot_id INT NOT NULL,
    note_text VARCHAR(255) NOT NULL,
    severity INT DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS pilot_note_log;
CREATE TABLE pilot_note_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    deleted_note_id INT,
    pilot_id INT,
    note_text VARCHAR(255),
    deleted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //

DROP TRIGGER IF EXISTS trg_pilot_note_before_insert //
CREATE TRIGGER trg_pilot_note_before_insert
BEFORE INSERT ON pilot_note
FOR EACH ROW
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pilot WHERE pilot_id = NEW.pilot_id) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Помилка цілісності: пілота з таким pilot_id не існує';
    END IF;
    
    IF NEW.severity < 1 OR NEW.severity > 5 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Помилка валідації: severity має бути в межах від 1 до 5';
    END IF;
END //

DROP TRIGGER IF EXISTS trg_pilot_note_before_update //
CREATE TRIGGER trg_pilot_note_before_update
BEFORE UPDATE ON pilot_note
FOR EACH ROW
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pilot WHERE pilot_id = NEW.pilot_id) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Помилка цілісності: неможливо оновити, pilot_id не існує';
    END IF;
END //

DROP TRIGGER IF EXISTS trg_pilot_before_delete //
CREATE TRIGGER trg_pilot_before_delete
BEFORE DELETE ON pilot
FOR EACH ROW
BEGIN
    IF EXISTS (SELECT 1 FROM pilot_note WHERE pilot_id = OLD.pilot_id) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Помилка цілісності: неможливо видалити пілота, оскільки існують пов\'язані нотатки';
    END IF;
END //

DROP TRIGGER IF EXISTS trg_pilot_note_after_delete //
CREATE TRIGGER trg_pilot_note_after_delete
AFTER DELETE ON pilot_note
FOR EACH ROW
BEGIN
    INSERT INTO pilot_note_log (deleted_note_id, pilot_id, note_text, deleted_at)
    VALUES (OLD.note_id, OLD.pilot_id, OLD.note_text, NOW());
END //

DROP TRIGGER IF EXISTS trg_pilot_note_log_no_delete //
CREATE TRIGGER trg_pilot_note_log_no_delete
BEFORE DELETE ON pilot_note_log
FOR EACH ROW
BEGIN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'Заборонено видаляти записи з журналу логів pilot_note_log';
END //

DROP PROCEDURE IF EXISTS sp_insert_pilot_note //
CREATE PROCEDURE sp_insert_pilot_note(
    IN p_pilot_id INT,
    IN p_note_text VARCHAR(255),
    IN p_severity INT
)
BEGIN
    INSERT INTO pilot_note (pilot_id, note_text, severity)
    VALUES (p_pilot_id, p_note_text, p_severity);
    SELECT LAST_INSERT_ID() AS inserted_note_id;
END //


DROP PROCEDURE IF EXISTS sp_add_pilot_qualification_by_names //
CREATE PROCEDURE sp_add_pilot_qualification_by_names(
    IN p_pilot_name VARCHAR(100),
    IN p_model_name VARCHAR(100),
    IN p_issue_date DATE
)
BEGIN
    DECLARE v_pilot_id INT;
    DECLARE v_model_id INT;

    SELECT pilot_id INTO v_pilot_id
    FROM pilot
    WHERE CONCAT(first_name, ' ', last_name) = p_pilot_name
    LIMIT 1;

    SELECT model_id INTO v_model_id
    FROM aircraft_model
    WHERE model_name = p_model_name
    LIMIT 1;

    IF v_pilot_id IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Пілота з таким іменем не знайдено';
    END IF;

    IF v_model_id IS NULL THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Модель літака з такою назвою не знайдено';
    END IF;

    INSERT IGNORE INTO pilot_aircraft_qualification (pilot_id, model_id, issue_date)
    VALUES (v_pilot_id, v_model_id, p_issue_date);

    SELECT v_pilot_id AS pilot_id, v_model_id AS model_id, p_issue_date AS issue_date;
END //


DROP PROCEDURE IF EXISTS sp_insert_ten_notes //
CREATE PROCEDURE sp_insert_ten_notes(IN p_pilot_id INT)
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 10 DO
        INSERT INTO pilot_note (pilot_id, note_text, severity)
        VALUES (p_pilot_id, CONCAT('Noname', i), 1);
        SET i = i + 1;
    END WHILE;
    SELECT CONCAT('Успішно додано 10 записів для pilot_id = ', p_pilot_id) AS status;
END //

DROP FUNCTION IF EXISTS fn_avg_note_severity //
CREATE FUNCTION fn_avg_note_severity()
RETURNS DECIMAL(5,2)
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_avg DECIMAL(5,2);
    SELECT IFNULL(AVG(severity), 0) INTO v_avg FROM pilot_note;
    RETURN v_avg;
END //

DROP PROCEDURE IF EXISTS sp_get_avg_note_severity //
CREATE PROCEDURE sp_get_avg_note_severity()
BEGIN
    SELECT fn_avg_note_severity() AS average_severity;
END //

DROP PROCEDURE IF EXISTS sp_split_notes_randomly //
CREATE PROCEDURE sp_split_notes_randomly()
BEGIN
    DECLARE done INT DEFAULT FALSE;
    DECLARE v_pilot_id INT;
    DECLARE v_note_text VARCHAR(255);
    DECLARE v_severity INT;
    DECLARE v_ts VARCHAR(20);
    DECLARE v_table1 VARCHAR(64);
    DECLARE v_table2 VARCHAR(64);
    DECLARE v_target_table VARCHAR(64);

    DECLARE cur CURSOR FOR SELECT pilot_id, note_text, severity FROM pilot_note;
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;

    SET v_ts = DATE_FORMAT(NOW(), '%Y%m%d_%H%i%s');
    SET v_table1 = CONCAT('pilot_note_part1_', v_ts);
    SET v_table2 = CONCAT('pilot_note_part2_', v_ts);

    SET @sql_create1 = CONCAT('CREATE TABLE ', v_table1, ' (note_id INT AUTO_INCREMENT PRIMARY KEY, pilot_id INT, note_text VARCHAR(255), severity INT)');
    PREPARE stmt1 FROM @sql_create1;
    EXECUTE stmt1;
    DEALLOCATE PREPARE stmt1;

    SET @sql_create2 = CONCAT('CREATE TABLE ', v_table2, ' (note_id INT AUTO_INCREMENT PRIMARY KEY, pilot_id INT, note_text VARCHAR(255), severity INT)');
    PREPARE stmt2 FROM @sql_create2;
    EXECUTE stmt2;
    DEALLOCATE PREPARE stmt2;

    OPEN cur;
    read_loop: LOOP
        FETCH cur INTO v_pilot_id, v_note_text, v_severity;
        IF done THEN
            LEAVE read_loop;
        END IF;

        IF RAND() < 0.5 THEN
            SET v_target_table = v_table1;
        ELSE
            SET v_target_table = v_table2;
        END IF;

        SET @sql_ins = CONCAT('INSERT INTO ', v_target_table, ' (pilot_id, note_text, severity) VALUES (?, ?, ?)');
        SET @p1 = v_pilot_id;
        SET @p2 = v_note_text;
        SET @p3 = v_severity;

        PREPARE stmt_ins FROM @sql_ins;
        EXECUTE stmt_ins USING @p1, @p2, @p3;
        DEALLOCATE PREPARE stmt_ins;
    END LOOP;
    CLOSE cur;

    SELECT v_table1 AS created_table_1, v_table2 AS created_table_2;
END //

DELIMITER ;

