DELIMITER $$
CREATE PROCEDURE sp_atualiza_preco (
IN p_idproduto INT,
IN p_novo_preco DECIMAL(10,2))
BEGIN
UPDATE produto
SET preco = p_novo_preco
WHERE idproduto = p_idproduto;
END$$
DELIMITER ;
