DELIMITER $$
CREATE TRIGGER trg_registrar_desligamento
BEFORE DELETE ON vendedor
FOR each row
BEGIN
INSERT INTO vendedores_desligados(
idvendedor,
nome,
salario,
data_nasc,
idendereco,
data_desligamento
)
VALUES(
OLD.idvendedor,
OLD.nome,
OLD.salario,
OLD.data_nasc,
OLD.idendereco,
NOW()
);
END $$
DELIMITER ;
