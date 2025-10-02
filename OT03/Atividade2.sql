select 
v.data_venda
from
vendas as v
inner join
vendas_has_produto as vhp on v.idvenda = vhp.idvenda
inner join 
produto as p on vhp.idproduto = p.idproduto
where p.descricao = 'Creme dental';