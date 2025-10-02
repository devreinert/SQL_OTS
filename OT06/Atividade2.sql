DELIMITER $$
CREATE TRIGGER trg_salarios_inicial_minimo
BEFORE INSERT ON vendedor
FOR EACH ROW
BEGIN
	IF NEW.salario < 1200.00 THEN
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = 'O salário inicial não pode ser menor que R$1200,00';
    END IF;
    END$$
    DELIMITER ;