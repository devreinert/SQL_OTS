select 
v.*
from
vendas as v
inner join
vendas_has_produto as vhp on vhp.idvenda = v.idvenda
inner join
produto as p on p.idproduto = vhp.idproduto
inner join
categoria as c on c.idcategoria = p.idcategoria
where c.descricao <> 'Higiene pessoal'