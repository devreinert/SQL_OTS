DELIMITER $$
create trigger trg_salario_minimo
BEFORE UPDATE ON vendedor
FOR EACH ROW
BEGIN
IF NEW.salario < OLD.salario THEN
SIGNAL SQLSTATE '4500'
SET MESSAGE_TEXT = 'O novo salário não pode ser menor que o salário atual.';
END IF;
END;

DELIMITER ;
