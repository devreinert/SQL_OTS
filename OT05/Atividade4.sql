create view atividade4 as
select  v.data_venda, sum(vhp.quantidade) as total_vendas
from vendas as v
inner join vendas_has_produto as vhp on v.idvenda = vhp.idvenda
group by v.data_venda
order by total_vendas ASC 
LIMIT 1;