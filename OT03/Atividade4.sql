select 
v.*
from
vendas as v
inner join
produto as p on vhp.idproduto = p.idproduto
inner join
categoria as c on p.idcategoria = c.idcategoria;