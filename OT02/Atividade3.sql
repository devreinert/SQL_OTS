select p.descricao as descricao_produto, 
p.preco,
c.descricao as descricao_categoria
from produto as p
inner join categoria as c on p.idcategoria = c.idcategoria;