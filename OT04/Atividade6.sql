select
p.*
from
categoria as c
inner join
produto as p on c.idcategoria = p.idcategoria
where
c.descricao <> 'Cama, mesa e banho' and c.descricao <> 'Limpeza';
