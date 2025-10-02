create view vw_vendas_por_dia as
select
v.data_venda,
p.descricao
from 
vendas as v
inner join
vendas_has_produto as vhp on v.idvenda = vhp.idvenda
inner join
produto as p on vhp.idproduto = p.idproduto
order by
v.data_venda desc