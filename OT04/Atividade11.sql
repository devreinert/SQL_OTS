select
sum(vhp.quantidade) as quantidade
from
vendas_has_produto as vhp
inner join
vendas as v on vhp.idvenda = v.idvenda
where
v.data_venda between '2021-07-08' and '2021-07-10';

