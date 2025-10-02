create view total_quantidade as
SELECT
sum(quantidade) 
FROM
vendas_has_produto;
