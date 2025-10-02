select 
sum(vhp.quantidade) as total_venda_escovas
from
vendas_has_produto as vhp
inner join
produto as p on vhp.idproduto = p.idproduto
where 
p.descricao = "Escova dental";
