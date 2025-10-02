DELIMITER $$
CREATE PROCEDURE sp_reajuste_precos(IN p_percentual_att decimal(10,2)) 
BEGIN
UPDATE produto
SET preco = preco + ((p_percentual_att * preco) / 100);
END$$
DELIMITER ;
