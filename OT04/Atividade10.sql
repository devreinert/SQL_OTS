select distinct
vhp.idproduto,
c.descricao as descricao
from
vendas_has_produto as vhp
inner join
produto as p on vhp.idproduto = p.idproduto
inner join
categoria as c on p.idcategoria = c.idcategoria

