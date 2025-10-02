select 
sum(p.preco * vhp.quantidade) as valor_total_venda
from
vendas_has_produto as vhp
inner join
produto as p on vhp.idproduto = p.idproduto
where 
vhp.idvenda = 2;
