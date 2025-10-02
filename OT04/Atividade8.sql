select
sum(vhp.idproduto * vhp.quantidade) as total_de_vendas
from
vendas_has_produto as vhp
where 
vhp.idproduto = '1';

