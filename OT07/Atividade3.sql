DELIMITER $$
CREATE PROCEDURE sp_reajuste_por_venda (
    IN p_idproduto INT
)
BEGIN
    -- 1. Declarar variáveis para armazenar a quantidade vendida e a porcentagem de aumento.
    DECLARE total_vendido INT;
    DECLARE fator_aumento DECIMAL(10, 4);

    -- 2. Calcular a soma da quantidade vendida para o produto específico.
    SELECT SUM(quantidade) INTO total_vendido
    FROM vendas_has_produto
    WHERE idproduto = p_idproduto;

    -- 3. Calcular o fator de aumento (Ex: 14 escovas vendidas -> fator de 1.14)
    -- O fator de aumento é: 1 + (total_vendido / 100)
    SET fator_aumento = 1.00 + (total_vendido / 100.00);

    -- 4. Atualizar o preço do produto utilizando o fator de aumento.
    UPDATE produto
    SET preco = preco * fator_aumento
    WHERE idproduto = p_idproduto;
END$$
DELIMITER ;