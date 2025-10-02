select 
c.idcategoria,
c.descricao as categoria,
p.idproduto,
p.descricao as produto,
p.preco
from
categoria as c
left join
produto as p on c.idcategoria = p.idcategoria;